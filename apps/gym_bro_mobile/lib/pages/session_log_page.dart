import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/training.dart';
import '../models/training_session.dart';
import '../services/api_service.dart';
import '../services/auth_manager.dart';
import '../services/offline/outbox.dart' show QueuedOfflineException;
import '../services/overload_history.dart';
import '../services/settings_service.dart';
import '../utils/one_rep_max.dart';
import '../utils/overload.dart';
import '../widgets/exercise_picker_sheet.dart';
import '../widgets/overload_chip.dart';
import '../widgets/plate_calculator_sheet.dart';
import '../widgets/rest_timer.dart';
import '../widgets/app_bottom_sheet.dart';
import 'workout_complete_page.dart';

/// Active workout logging screen.
/// Pass [training] for a structured session following a program,
/// or null for a free-form ad-hoc session.
///
/// After each logged set a rest countdown starts; a trophy pops up when the
/// API reports a personal record; sets logged offline stay visible as
/// pending until the outbox syncs them. Finishing opens [WorkoutCompletePage].
/// A PR set's row stays gold. Each exercise shows last time's sets and a
/// progressive-overload suggestion (ghosted into empty fields, one tap fills
/// it in) once its history loads; without history or offline there's none.
///
/// A trainer passes [clientId] (and [clientName]) to run the session for
/// someone they coach; it's saved as the client's, with the trainer on it.
///
/// [resume] reopens a session still in progress (see [resumeSession]) with
/// the sets already logged. Leaving asks first: the session stays open to
/// resume later, or is discarded.
class SessionLogPage extends StatefulWidget {
  final Training? training;
  final String? clientId;
  final String? clientName;

  /// The planned workout this session confirms (marked done once logged).
  final String? planEntryId;

  /// A session in progress to carry on with, with its set logs.
  final TrainingSession? resume;

  const SessionLogPage({
    super.key,
    this.training,
    this.clientId,
    this.clientName,
    this.planEntryId,
    this.resume,
  });

  @override
  State<SessionLogPage> createState() => _SessionLogPageState();
}

class _SessionLogPageState extends State<SessionLogPage> {
  final _api = ApiService();
  final _rest = RestTimerController();
  final _settings = SettingsService.instance;

  TrainingSession? _session;
  bool _starting = true;
  bool _finishing = false;
  String? _error;

  /// Set once the user chose to leave (or discard), so the pop goes through.
  bool _leaving = false;

  /// Free-form sets already logged in a resumed session.
  List<SessionSetLog> _restoredAdHoc = const [];

  /// PRs reported this session, for the summary.
  int _prCount = 0;
  OverlayEntry? _prOverlay;

  // Live elapsed time
  late final Timer _timer;
  Duration _elapsed = Duration.zero;

  // Per-set logging state. Key: set index, value: logged drops.
  final Map<int, List<_LoggedDrop>> _loggedDrops = {};
  final Set<int> _pendingSets = {};

  /// Sets that were a PR → the exercise it was for (null when unknown).
  final Map<int, String?> _prSets = {};

  /// Last time's sets per exercise, for the suggestions (never awaited).
  late final OverloadHistory _history = OverloadHistory(userId: widget.clientId);

  /// Last weight (kg) the user entered; pre-fills the plate calculator.
  double? _lastWeightKg;

  @override
  void initState() {
    super.initState();
    final resume = widget.resume;
    if (resume != null) {
      _restore(resume);
    } else {
      _startSession();
    }
    _history.addListener(_onHistory);
    _history.load([
      for (final set in widget.training?.sets ?? const <TrainingSet>[])
        for (final ex in set.exercises) ex.exerciseId,
    ]);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      // From the session's start, so a resumed session shows its real length.
      final started = _session?.startedAt;
      setState(() {
        if (started == null) {
          _elapsed += const Duration(seconds: 1);
        } else {
          final d = DateTime.now().difference(started);
          _elapsed = d.isNegative ? Duration.zero : d;
        }
      });
    });
  }

  /// Picks up [s] where it was left: its logged sets show as done.
  void _restore(TrainingSession s) {
    _session = s;
    _starting = false;
    final sets = widget.training?.sets ?? const <TrainingSet>[];
    final adHoc = <SessionSetLog>[];
    for (final log in s.setLogs) {
      final i = sets.indexWhere((t) => t.id == log.trainingSetId);
      if (i < 0) {
        adHoc.add(log);
        continue;
      }
      final planned = {
        for (final ex in sets[i].exercises)
          for (final d in ex.drops) d.id: ex,
      };
      _loggedDrops[i] = [
        for (final d in log.dropLogs)
          _LoggedDrop(
            trainingSetDropId: d.trainingSetDropId,
            exerciseId: planned[d.trainingSetDropId]?.exerciseId ?? log.exerciseId,
            exerciseName: planned[d.trainingSetDropId]?.exercise?.name ?? log.exerciseName ?? '',
            dropNumber: d.dropNumber,
            repType: d.repTypeActual,
            repCount: d.repCountActual,
            weightKg: d.weightKgActual,
            side: d.side,
          ),
      ];
    }
    _restoredAdHoc = adHoc;
  }

  bool get _hasLoggedSets =>
      _loggedDrops.isNotEmpty || _restoredAdHoc.isNotEmpty || _adHocCount > 0;

  /// Sets logged in the free-form logger this visit.
  int _adHocCount = 0;

  /// Back while a session is open: keep it for later, discard it, or stay.
  Future<void> _confirmLeave() async {
    final l10n = context.l10n;
    final choice = await showDialog<_LeaveChoice>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.trainingLogLeaveTitle),
        content: Text(_hasLoggedSets ? l10n.trainingLogLeaveMessage : l10n.trainingLogLeaveMessageEmpty),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, _LeaveChoice.discard),
            style: TextButton.styleFrom(foregroundColor: Theme.of(ctx).colorScheme.error),
            child: Text(l10n.trainingLogDiscard),
          ),
          TextButton(onPressed: () => Navigator.pop(ctx, _LeaveChoice.stay), child: Text(l10n.trainingLogKeepGoing)),
          FilledButton(onPressed: () => Navigator.pop(ctx, _LeaveChoice.leave), child: Text(l10n.trainingLogLeave)),
        ],
      ),
    );
    if (!mounted || choice == null || choice == _LeaveChoice.stay) return;
    if (choice == _LeaveChoice.discard) {
      final messenger = ScaffoldMessenger.of(context);
      try {
        final token = await AuthManager.instance.getValidToken();
        await _api.deleteTrainingSession(token, _session!.id);
      } catch (e) {
        messenger.showSnackBar(SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))));
        return;
      }
      _rest.skip();
    }
    if (!mounted) return;
    // PopScope reads canPop from the last build: pop once it allows it.
    setState(() => _leaving = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Navigator.of(context).pop(true);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _rest.dispose();
    _history.dispose();
    _prOverlay?.remove();
    _prOverlay = null;
    super.dispose();
  }

  void _onHistory() {
    if (mounted) setState(() {});
  }

  Future<void> _startSession() async {
    setState(() {
      _starting = true;
      _error = null;
    });
    try {
      final token = await AuthManager.instance.getValidToken();
      final session = await _api.startTrainingSession(
        token,
        trainingId: widget.training?.id,
        userId: widget.clientId,
        planEntryId: widget.planEntryId,
      );
      if (!mounted) return;
      setState(() {
        _session = session;
        _starting = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _starting = false;
      });
    }
  }

  Future<void> _finishSession() async {
    if (_session == null) return;
    final l10n = context.l10n;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.trainingLogFinishTitle),
        content: Text(_pendingSets.isNotEmpty
            ? l10n.trainingLogFinishMessageOffline
            : widget.clientName != null
                ? l10n.trainingLogFinishMessageClient(widget.clientName!)
                : l10n.trainingLogFinishMessage),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.trainingLogKeepGoing)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.trainingLogFinish)),
        ],
      ),
    );
    if (confirm != true || !mounted) return;
    setState(() => _finishing = true);
    final messenger = ScaffoldMessenger.of(context);
    final cs = Theme.of(context).colorScheme;
    try {
      final token = await AuthManager.instance.getValidToken();
      final ended = await _api.endTrainingSession(token, _session!.id);
      _rest.skip();
      if (!mounted) return;
      final navigator = Navigator.of(context);
      navigator.pop(true);
      // Sharing lives on the summary now.
      navigator.push(MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => WorkoutCompletePage(session: ended, prCount: _prCount, clientName: widget.clientName),
      ));
    } catch (e) {
      if (!mounted) return;
      setState(() => _finishing = false);
      messenger.showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', ''),
              style: TextStyle(color: cs.onError)),
          backgroundColor: cs.error,
        ),
      );
    }
  }

  /// Called after every logged set (online or queued offline).
  void _onSetLogged({
    SessionSetLog? result,
    bool queued = false,
    required String Function(String? exerciseId) exerciseName,
    int? restSeconds,
    double? weightKg,
    String? nextUp,
  }) {
    // A light tap for every set; a PR gets its own thump below.
    if (result?.isPr != true) HapticFeedback.lightImpact();
    if (weightKg != null && weightKg > 0) _lastWeightKg = weightKg;
    // Shown with the rest on the lock screen.
    _rest
      ..exercise = exerciseName(null)
      ..nextUp = nextUp;
    _rest.start(restSeconds != null && restSeconds > 0 ? restSeconds : null);

    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    if (queued) {
      messenger.showSnackBar(SnackBar(
        content: Row(
          children: [
            const Icon(Icons.cloud_upload_outlined),
            const SizedBox(width: 12),
            Expanded(child: Text(l10n.trainingLogOfflineSaved)),
          ],
        ),
      ));
      return;
    }
    if (result != null && result.isPr) {
      final name = exerciseName(result.prExerciseId);
      final e1rm = result.prE1rm;
      _prCount++;
      _celebratePr(e1rm != null
          ? l10n.trainingLogNewPrWithE1rm(name, _settings.formatWeight(e1rm))
          : l10n.trainingLogNewPr(name));
    }
  }

  /// The exercises of the first set still to log after [index] (wrapping
  /// around), for the rest on the lock screen.
  String? _nextUpAfter(List<TrainingSet> sets, int index) {
    for (var k = 1; k < sets.length; k++) {
      final j = (index + k) % sets.length;
      if (_loggedDrops.containsKey(j)) continue;
      final names = [
        for (final ex in sets[j].exercises)
          if ((ex.exercise?.name ?? '').isNotEmpty) ex.exercise!.name,
      ];
      return names.isEmpty ? null : names.join(' + ');
    }
    return null;
  }

  /// A trophy popping up over the page for a moment, with a thump.
  void _celebratePr(String message) {
    HapticFeedback.heavyImpact();
    _prOverlay?.remove();
    final entry = OverlayEntry(builder: (_) => _PrCelebration(message: message));
    _prOverlay = entry;
    Overlay.of(context).insert(entry);
    Future.delayed(_PrCelebration.duration, () {
      if (_prOverlay != entry) return;
      entry.remove();
      _prOverlay = null;
    });
  }

  String get _elapsedLabel {
    final h = _elapsed.inHours;
    final m = _elapsed.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = _elapsed.inSeconds.remainder(60).toString().padLeft(2, '0');
    return h > 0 ? '$h:$m:$s' : '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    if (_starting) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.trainingLogStarting)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null || _session == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.trainingLogCouldNotStart)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(_error ?? l10n.commonSomethingWentWrong,
                  style: TextStyle(color: cs.error), textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton.tonal(onPressed: _startSession, child: Text(l10n.commonRetry)),
              TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.commonBack)),
            ]),
          ),
        ),
      );
    }

    final sets = widget.training?.sets ?? [];

    return ValueListenableBuilder<String>(
      valueListenable: _settings.weightUnit,
      builder: (context, _, _) => PopScope(
        canPop: _finishing || _leaving,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _confirmLeave();
        },
        child: Scaffold(
        appBar: AppBar(
          title: widget.clientName == null
              ? Text(widget.training?.name ?? l10n.trainingSessionFree)
              : ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    widget.training?.name ?? l10n.trainingSessionFree,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(l10n.customersSessionWith(widget.clientName!)),
                ),
          actions: [
            Center(
              child: Text(
                _elapsedLabel,
                semanticsLabel: l10n.trainingLogElapsed(_elapsedLabel),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ),
            IconButton(
              tooltip: l10n.trainingLogPlateTooltip,
              icon: const Icon(Icons.calculate_outlined),
              onPressed: () => showPlateCalculator(context, initialWeightKg: _lastWeightKg),
            ),
            IconButton(
              tooltip: l10n.trainingLogStartRest,
              icon: const Icon(Icons.timer_outlined),
              onPressed: () => _rest.start(),
            ),
            if (_finishing)
              const Padding(
                padding: EdgeInsets.all(16),
                child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)),
              )
            else
              TextButton(
                onPressed: _finishSession,
                child: Text(l10n.trainingLogFinish,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
          ],
        ),
        body: Column(
          children: [
            RestTimerBanner(controller: _rest),
            Expanded(
              child: sets.isEmpty
                  ? _FreeFormLogger(
                      session: _session!,
                      api: _api,
                      history: _history,
                      restored: _restoredAdHoc,
                      onLogged: ({
                        SessionSetLog? result,
                        bool queued = false,
                        required String Function(String? exerciseId) exerciseName,
                        int? restSeconds,
                        double? weightKg,
                        String? nextUp,
                      }) {
                        _adHocCount++;
                        _onSetLogged(
                          result: result,
                          queued: queued,
                          exerciseName: exerciseName,
                          restSeconds: restSeconds,
                          weightKg: weightKg,
                          nextUp: nextUp,
                        );
                      },
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                      itemCount: sets.length,
                      itemBuilder: (context, i) {
                        final set = sets[i];
                        return _SetLogger(
                          key: ValueKey(set.id),
                          set: set,
                          setIndex: i,
                          session: _session!,
                          api: _api,
                          loggedDrops: _loggedDrops[i] ?? [],
                          pending: _pendingSets.contains(i),
                          history: _history,
                          isPr: _prSets.containsKey(i),
                          prExerciseId: _prSets[i],
                          onLogged: (drops, result, queued) {
                            setState(() {
                              _loggedDrops[i] = drops;
                              if (queued) _pendingSets.add(i);
                              if (result != null && result.isPr) _prSets[i] = result.prExerciseId;
                            });
                            final heaviest = drops
                                .map((d) => d.weightKg ?? 0)
                                .fold<double>(0, (a, b) => a > b ? a : b);
                            _onSetLogged(
                              result: result,
                              queued: queued,
                              restSeconds: set.restSeconds,
                              weightKg: heaviest,
                              nextUp: _nextUpAfter(sets, i),
                              exerciseName: (id) {
                                final name =
                                    drops.where((d) => d.exerciseId == id).firstOrNull?.exerciseName ??
                                        drops.firstOrNull?.exerciseName;
                                return name == null || name.isEmpty ? l10n.trainingLogExercise : name;
                              },
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

enum _LeaveChoice { stay, leave, discard }

/// Reopens [sessionId], still in progress, in the live logger (with the
/// training it follows). A trainer resuming a client's session runs it for
/// them. Completes when the logger closes; true when something changed.
Future<bool> resumeSession(BuildContext context, String sessionId, {String? clientName}) async {
  final navigator = Navigator.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final api = ApiService();
  try {
    final token = await AuthManager.instance.getValidToken();
    final session = await api.getTrainingSession(token, sessionId);
    final training = session.trainingId == null ? null : await api.getTraining(token, session.trainingId!);
    final me = AuthManager.instance.profile?.id;
    final forClient = me != null && session.userId != me;
    final changed = await navigator.push<bool>(MaterialPageRoute(
      builder: (_) => SessionLogPage(
        training: training,
        resume: session,
        clientId: forClient ? session.userId : null,
        clientName: forClient ? clientName : null,
      ),
    ));
    return changed ?? false;
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))));
    return false;
  }
}

typedef _OnSetLogged = void Function({
  SessionSetLog? result,
  bool queued,
  required String Function(String? exerciseId) exerciseName,
  int? restSeconds,
  double? weightKg,
  String? nextUp,
});

// ── Structured set logger ─────────────────────────────────────────────────────

class _SetLogger extends StatefulWidget {
  final TrainingSet set;
  final int setIndex;
  final TrainingSession session;
  final ApiService api;
  final List<_LoggedDrop> loggedDrops;
  final bool pending;
  final OverloadHistory history;

  /// Logged as a PR (for [prExerciseId] when known).
  final bool isPr;
  final String? prExerciseId;
  final void Function(List<_LoggedDrop> drops, SessionSetLog? result, bool queued) onLogged;

  const _SetLogger({
    super.key,
    required this.set,
    required this.setIndex,
    required this.session,
    required this.api,
    required this.loggedDrops,
    required this.pending,
    required this.history,
    this.isPr = false,
    this.prExerciseId,
    required this.onLogged,
  });

  @override
  State<_SetLogger> createState() => _SetLoggerState();
}

class _SetLoggerState extends State<_SetLogger> {
  bool _logging = false;
  bool _done = false;

  // Build editing state from planned drops
  late final List<_LoggedDrop> _drops;

  @override
  void initState() {
    super.initState();
    _drops = widget.loggedDrops.isNotEmpty ? List.from(widget.loggedDrops) : _buildFromPlan();
    _done = widget.loggedDrops.isNotEmpty;
  }

  List<_LoggedDrop> _buildFromPlan() {
    final result = <_LoggedDrop>[];
    for (final ex in widget.set.exercises) {
      for (final drop in ex.drops) {
        result.add(_LoggedDrop(
          trainingSetDropId: drop.id,
          exerciseId: ex.exerciseId,
          // Empty = unknown; rendered as the localized "Exercise" fallback.
          exerciseName: ex.exercise?.name ?? '',
          dropNumber: drop.dropNumber,
          repType: drop.repType,
          repCount: drop.repCount,
          weightKg: drop.weightKg,
          side: drop.side,
        ));
      }
    }
    return result;
  }

  /// What to try for each exercise in the set, from last time.
  Map<String, OverloadSuggestion> _suggestions() {
    final out = <String, OverloadSuggestion>{};
    for (final ex in widget.set.exercises) {
      final target = ex.drops.where((d) => d.repType == RepType.count && d.repCount != null).firstOrNull?.repCount;
      final s = suggestionFor(
        widget.history[ex.exerciseId],
        targetReps: target,
        isolation: isIsolationExercise(ex.exercise),
      );
      if (s != null) out[ex.exerciseId] = s;
    }
    return out;
  }

  /// Fills [s] into the exercise's rows that have no weight yet (all of its
  /// rows when every one has a weight already).
  void _applySuggestion(String exerciseId, OverloadSuggestion s) {
    HapticFeedback.selectionClick();
    final rows = [for (final (i, d) in _drops.indexed) if (d.exerciseId == exerciseId) i];
    final empty = rows.where((i) => _drops[i].weightKg == null).toList();
    setState(() {
      for (final i in empty.isEmpty ? rows : empty) {
        final d = _drops[i];
        _drops[i] = d.copyWith(
          repCount: d.repType == RepType.count ? s.reps : null,
          weightKg: s.weightKg,
          clearWeight: s.weightKg == null,
        );
      }
    });
  }

  /// The row that set the PR: the best e1RM of the PR's exercise.
  int? _prRow() {
    if (!widget.isPr || !_done) return null;
    int? best;
    double bestE1rm = -1;
    for (final (i, d) in _drops.indexed) {
      if (widget.prExerciseId != null && d.exerciseId != widget.prExerciseId) continue;
      final e = d.repType == RepType.count ? epleyOneRepMax(d.weightKg, d.repCount) ?? 0 : 0.0;
      if (best == null || e > bestE1rm) {
        best = i;
        bestE1rm = e;
      }
    }
    return best;
  }

  Future<void> _logSet() async {
    setState(() => _logging = true);
    final data = {
      'training_set_id': widget.set.id,
      'position': widget.setIndex,
      'drops': _drops.map((d) => d.toJson()).toList(),
    };
    try {
      final token = await AuthManager.instance.getValidToken();
      final result = await widget.api.logSessionSet(token, widget.session.id, data);
      if (!mounted) return;
      setState(() {
        _done = true;
        _logging = false;
      });
      widget.onLogged(List.from(_drops), result, false);
    } on QueuedOfflineException {
      if (!mounted) return;
      setState(() {
        _done = true;
        _logging = false;
      });
      widget.onLogged(List.from(_drops), null, true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _logging = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              context.l10n
                  .trainingLogCouldNotLogSet(e.toString().replaceFirst('Exception: ', '')),
              style: TextStyle(color: Theme.of(context).colorScheme.onError)),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final pending = widget.pending;
    final rest = widget.set.restSeconds;
    final suggestions = _done ? const <String, OverloadSuggestion>{} : _suggestions();
    final prRow = _prRow();
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: !_done
              ? Colors.transparent
              : pending
                  ? cs.tertiary
                  : widget.isPr
                      ? _PrCelebration._gold
                      : cs.primary,
          width: 1.5,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    rest != null && rest > 0
                        ? l10n.trainingLogSetHeaderWithRest(
                            widget.setIndex + 1, widget.set.type.label(l10n), formatRestTime(rest))
                        : l10n.trainingLogSetHeader(widget.setIndex + 1, widget.set.type.label(l10n)),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                if (_done && pending)
                  Tooltip(
                    message: l10n.trainingLogSavedOfflineTooltip,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.cloud_upload_outlined, color: cs.tertiary, size: 18),
                        const SizedBox(width: 4),
                        Text(l10n.trainingLogPending,
                            style: TextStyle(color: cs.tertiary, fontSize: 12)),
                      ],
                    ),
                  )
                else if (_done)
                  Icon(Icons.check_circle,
                      color: cs.primary, size: 20, semanticLabel: l10n.trainingLogLogged)
                else if (_logging)
                  const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                else
                  TextButton(onPressed: _logSet, child: Text(l10n.trainingLogLogSet)),
              ],
            ),
            const SizedBox(height: 8),
            if (!_done)
              for (final ex in widget.set.exercises.where((e) => suggestions.containsKey(e.exerciseId)))
                OverloadChip(
                  last: widget.history[ex.exerciseId],
                  suggestion: suggestions[ex.exerciseId],
                  onApply: () => _applySuggestion(ex.exerciseId, suggestions[ex.exerciseId]!),
                ),
            ..._drops.asMap().entries.map((entry) {
              final i = entry.key;
              final d = entry.value;
              final row = _DropLogRow(
                drop: d,
                enabled: !_done,
                ghost: suggestions[d.exerciseId],
                onChange: (updated) => setState(() => _drops[i] = updated),
              );
              return i == prRow ? _GoldPrHighlight(child: row) : row;
            }),
          ],
        ),
      ),
    );
  }
}

// ── Free-form logger (no training plan) ───────────────────────────────────────

class _AdHocEntry {
  final String exerciseName;
  final String summary;
  final bool pending;
  final bool isPr;

  const _AdHocEntry({
    required this.exerciseName,
    required this.summary,
    this.pending = false,
    this.isPr = false,
  });
}

/// What [_AdHocSetSheet] pops with.
class _AdHocResult {
  final _AdHocEntry entry;
  final SessionSetLog? result;
  final double? weightKg;
  const _AdHocResult(this.entry, this.result, this.weightKg);
}

class _FreeFormLogger extends StatefulWidget {
  final TrainingSession session;
  final ApiService api;
  final OverloadHistory history;
  final _OnSetLogged onLogged;

  /// Sets already logged (a resumed session), shown first.
  final List<SessionSetLog> restored;

  const _FreeFormLogger({
    required this.session,
    required this.api,
    required this.history,
    required this.onLogged,
    this.restored = const [],
  });

  @override
  State<_FreeFormLogger> createState() => _FreeFormLoggerState();
}

class _FreeFormLoggerState extends State<_FreeFormLogger> {
  final List<_AdHocEntry> _logged = [];
  Exercise? _lastExercise;
  bool _restoredDone = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_restoredDone) return;
    _restoredDone = true;
    final l10n = context.l10n;
    final settings = SettingsService.instance;
    for (final log in widget.restored) {
      final d = log.dropLogs.firstOrNull;
      if (d == null) continue;
      final reps = d.repTypeActual == RepType.count && d.repCountActual != null
          ? l10n.trainingProgressRepsCount(d.repCountActual!)
          : d.repTypeActual.label(l10n);
      final w = d.weightKgActual;
      _logged.add(_AdHocEntry(
        exerciseName: log.exerciseName ?? l10n.trainingLogExercise,
        summary: w != null ? '$reps @ ${settings.formatWeight(w)}' : reps,
      ));
    }
  }

  Future<void> _logSet() async {
    final r = await showAppBottomSheet<_AdHocResult>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _AdHocSetSheet(
        session: widget.session,
        api: widget.api,
        history: widget.history,
        position: _logged.length,
        initialExercise: _lastExercise,
        onExercisePicked: (e) => _lastExercise = e,
      ),
    );
    if (r == null || !mounted) return;
    setState(() => _logged.add(r.entry));
    widget.onLogged(
      result: r.result,
      queued: r.entry.pending,
      weightKg: r.weightKg,
      exerciseName: (_) => r.entry.exerciseName,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Column(
      children: [
        Expanded(
          child: _logged.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.fitness_center, size: 44, color: cs.outline),
                      const SizedBox(height: 12),
                      Text(l10n.trainingLogFirstSetHint,
                          style: TextStyle(color: cs.onSurfaceVariant)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _logged.length,
                  itemBuilder: (context, i) {
                    final entry = _logged[i];
                    final tile = MergeSemantics(
                      child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            entry.pending ? cs.tertiaryContainer : cs.primaryContainer,
                        child: Icon(
                          entry.pending
                              ? Icons.cloud_upload_outlined
                              : entry.isPr
                                  ? Icons.emoji_events
                                  : Icons.check,
                          color: entry.pending ? cs.onTertiaryContainer : cs.onPrimaryContainer,
                          size: 18,
                        ),
                      ),
                      title: Text(entry.exerciseName),
                      subtitle: Text([
                        entry.summary,
                        if (entry.pending) l10n.trainingLogPendingSync,
                        if (entry.isPr) l10n.trainingLogNewPrShort,
                      ].join(' · ')),
                      ),
                    );
                    if (!entry.isPr) return tile;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: _GoldPrHighlight(showTrophy: false, child: tile),
                    );
                  },
                ),
        ),
        // Clear of the system navigation bar (edge-to-edge on Android 15+).
        SafeArea(
          top: false,
          child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _logSet,
              icon: const Icon(Icons.add),
              label: Text(l10n.trainingLogLogASet),
            ),
          ),
        ),
        ),
      ],
    );
  }
}

// ── Ad-hoc set sheet ──────────────────────────────────────────────────────────

class _AdHocSetSheet extends StatefulWidget {
  final TrainingSession session;
  final ApiService api;
  final OverloadHistory history;
  final int position;
  final Exercise? initialExercise;
  final ValueChanged<Exercise> onExercisePicked;

  const _AdHocSetSheet({
    required this.session,
    required this.api,
    required this.history,
    required this.position,
    this.initialExercise,
    required this.onExercisePicked,
  });

  @override
  State<_AdHocSetSheet> createState() => _AdHocSetSheetState();
}

class _AdHocSetSheetState extends State<_AdHocSetSheet> {
  final _settings = SettingsService.instance;
  final _reps = TextEditingController();
  final _weight = TextEditingController();
  RepType _repType = RepType.count;
  bool _saving = false;
  Exercise? _exercise;
  String? _error;

  @override
  void initState() {
    super.initState();
    _exercise = widget.initialExercise;
    widget.history.addListener(_onHistory);
    widget.history.load([_exercise?.id]);
  }

  @override
  void dispose() {
    widget.history.removeListener(_onHistory);
    _reps.dispose();
    _weight.dispose();
    super.dispose();
  }

  void _onHistory() {
    if (mounted) setState(() {});
  }

  OverloadSuggestion? get _suggestion => suggestionFor(
        widget.history[_exercise?.id],
        isolation: isIsolationExercise(_exercise),
      );

  void _applySuggestion(OverloadSuggestion s) {
    HapticFeedback.selectionClick();
    setState(() {
      _repType = RepType.count;
      _reps.text = '${s.reps}';
      _weight.text = suggestedWeightText(s);
      _error = null;
    });
  }

  Future<void> _pickExercise() async {
    final picked = await showExercisePicker(context);
    if (picked != null && mounted) {
      widget.onExercisePicked(picked);
      widget.history.load([picked.id]);
      setState(() {
        _exercise = picked;
        _error = null;
      });
    }
  }

  double? get _weightDisplay => double.tryParse(_weight.text.trim().replaceAll(',', '.'));

  double? get _weightKg {
    final w = _weightDisplay;
    return w == null ? null : double.parse(_settings.fromDisplayWeight(w).toStringAsFixed(2));
  }

  Future<void> _save() async {
    if (_exercise == null) {
      setState(() => _error = context.l10n.trainingLogPickExercise);
      return;
    }
    final reps = int.tryParse(_reps.text.trim());
    if (_repType == RepType.count && reps == null) {
      setState(() => _error = context.l10n.trainingLogEnterReps);
      return;
    }
    final weightText = _weight.text.trim();
    if (weightText.isNotEmpty && _weightDisplay == null) {
      setState(() => _error = context.l10n.trainingSessionWeightNumber);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final weightKg = _weightKg;
    final data = {
      'exercise_id': _exercise!.id,
      'position': widget.position,
      'drops': [
        {
          'drop_number': 0,
          'rep_type_actual': _repType.apiValue,
          'rep_count_actual': _repType == RepType.count ? reps : null,
          'weight_kg_actual': weightKg,
          'side': 'both',
        }
      ],
    };
    final l10n = context.l10n;
    final repsLabel = _repType == RepType.count
        ? l10n.trainingProgressRepsCount(reps!)
        : _repType.label(l10n);
    final weightLabel = weightKg != null ? ' @ ${_settings.formatWeight(weightKg)}' : '';
    final summary = '$repsLabel$weightLabel';
    try {
      final token = await AuthManager.instance.getValidToken();
      final result = await widget.api.logSessionSet(token, widget.session.id, data);
      if (!mounted) return;
      Navigator.pop(
        context,
        _AdHocResult(
          _AdHocEntry(exerciseName: _exercise!.name, summary: summary, isPr: result.isPr),
          result,
          weightKg,
        ),
      );
    } on QueuedOfflineException {
      if (!mounted) return;
      Navigator.pop(
        context,
        _AdHocResult(
          _AdHocEntry(exerciseName: _exercise!.name, summary: summary, pending: true),
          null,
          weightKg,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final unit = _settings.weightUnit.value;
    final e1rm = _repType == RepType.count
        ? epleyOneRepMax(_weightKg, int.tryParse(_reps.text.trim()))
        : null;
    final suggestion = _suggestion;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        left: 16,
        right: 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.trainingLogLogSet, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            InkWell(
              onTap: _saving ? null : _pickExercise,
              borderRadius: BorderRadius.circular(4),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: l10n.trainingLogExercise,
                  suffixIcon: const Icon(Icons.search),
                ),
                child: Text(
                  _exercise?.name ?? l10n.trainingLogChooseExercise,
                  style: _exercise == null ? TextStyle(color: cs.onSurfaceVariant) : null,
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (suggestion != null)
              OverloadChip(
                last: widget.history[_exercise?.id],
                suggestion: suggestion,
                onApply: _saving ? null : () => _applySuggestion(suggestion),
              ),
            DropdownButtonFormField<RepType>(
              initialValue: _repType,
              decoration: InputDecoration(labelText: l10n.trainingLogRepType),
              items: RepType.values
                  .map((t) => DropdownMenuItem(value: t, child: Text(t.label(l10n))))
                  .toList(),
              onChanged: (v) => setState(() => _repType = v ?? _repType),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_repType == RepType.count) ...[
                  Expanded(
                    child: TextField(
                      controller: _reps,
                      decoration: InputDecoration(
                        labelText: l10n.trainingRepTypeCount,
                        hintText: suggestion != null ? '${suggestion.reps}' : null,
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: TextField(
                    controller: _weight,
                    decoration: InputDecoration(
                      labelText: l10n.trainingLogWeight,
                      suffixText: unit,
                      hintText: suggestion != null && suggestion.hasWeight
                          ? suggestedWeightText(suggestion)
                          : l10n.trainingLogBodyweightHint,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                IconButton(
                  tooltip: l10n.trainingPlateTitle,
                  icon: const Icon(Icons.calculate_outlined),
                  onPressed: () => showPlateCalculator(context, initialWeightKg: _weightKg),
                ),
              ],
            ),
            if (e1rm != null) ...[
              const SizedBox(height: 8),
              Text(
                l10n.trainingLogEstimated1rm(_settings.formatWeight(e1rm)),
                style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12),
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: TextStyle(color: cs.error)),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: _saving
                  ? const Center(child: CircularProgressIndicator())
                  : FilledButton(onPressed: _save, child: Text(l10n.trainingLogLog)),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Drop log row ──────────────────────────────────────────────────────────────

class _DropLogRow extends StatefulWidget {
  final _LoggedDrop drop;
  final bool enabled;

  /// Shown greyed in empty fields.
  final OverloadSuggestion? ghost;
  final ValueChanged<_LoggedDrop> onChange;

  const _DropLogRow({required this.drop, required this.onChange, this.enabled = true, this.ghost});

  @override
  State<_DropLogRow> createState() => _DropLogRowState();
}

class _DropLogRowState extends State<_DropLogRow> {
  final _settings = SettingsService.instance;
  late final TextEditingController _reps;
  late final TextEditingController _weight;

  @override
  void initState() {
    super.initState();
    _reps = TextEditingController(text: widget.drop.repCount?.toString() ?? '');
    final w = widget.drop.weightKg;
    _weight = TextEditingController(text: w == null ? '' : _fmt(_settings.toDisplayWeight(w)));
  }

  static String _fmt(double v) {
    final r = double.parse(v.toStringAsFixed(1));
    return r == r.truncateToDouble() ? r.toInt().toString() : r.toString();
  }

  /// A suggestion filled in from outside: show it in the fields.
  @override
  void didUpdateWidget(covariant _DropLogRow old) {
    super.didUpdateWidget(old);
    final d = widget.drop;
    if (d.repCount != old.drop.repCount && d.repCount != null && int.tryParse(_reps.text.trim()) != d.repCount) {
      _reps.text = '${d.repCount}';
    }
    final w = d.weightKg;
    if (w != old.drop.weightKg && w != null) {
      final shown = double.tryParse(_weight.text.trim().replaceAll(',', '.'));
      final want = _settings.toDisplayWeight(w);
      if (shown == null || (shown - want).abs() > 0.05) _weight.text = _fmt(want);
    }
  }

  @override
  void dispose() {
    _reps.dispose();
    _weight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = widget.drop;
    final ghost = widget.ghost;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(d.exerciseName.isEmpty ? l10n.trainingLogExercise : d.exerciseName,
                style: const TextStyle(fontSize: 13)),
          ),
          if (d.repType == RepType.count)
            SizedBox(
              width: 56,
              child: TextField(
                controller: _reps,
                enabled: widget.enabled,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: ghost != null ? '${ghost.reps}' : l10n.trainingRepTypeCount,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                ),
                onChanged: (v) => widget.onChange(d.copyWith(repCount: int.tryParse(v))),
              ),
            )
          else
            Text(d.repType.label(l10n), style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 8),
          SizedBox(
            // Room for a ghosted suggestion like "13.75".
            width: 76,
            child: TextField(
              controller: _weight,
              enabled: widget.enabled,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: ghost != null && ghost.hasWeight ? suggestedWeightText(ghost) : _settings.weightUnit.value,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              ),
              onChanged: (v) {
                final display = double.tryParse(v.trim().replaceAll(',', '.'));
                widget.onChange(d.copyWith(
                  weightKg: display == null
                      ? null
                      : double.parse(_settings.fromDisplayWeight(display).toStringAsFixed(2)),
                  clearWeight: display == null,
                ));
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── Data class ────────────────────────────────────────────────────────────────

class _LoggedDrop {
  final String? trainingSetDropId;
  final String? exerciseId;
  final String exerciseName;
  final int dropNumber;
  final RepType repType;
  final int? repCount;
  final double? weightKg;
  final BodySide side;

  const _LoggedDrop({
    this.trainingSetDropId,
    this.exerciseId,
    required this.exerciseName,
    required this.dropNumber,
    required this.repType,
    this.repCount,
    this.weightKg,
    required this.side,
  });

  _LoggedDrop copyWith({int? repCount, double? weightKg, bool clearWeight = false}) => _LoggedDrop(
        trainingSetDropId: trainingSetDropId,
        exerciseId: exerciseId,
        exerciseName: exerciseName,
        dropNumber: dropNumber,
        repType: repType,
        repCount: repCount ?? this.repCount,
        weightKg: clearWeight ? null : (weightKg ?? this.weightKg),
        side: side,
      );

  Map<String, dynamic> toJson() => {
        'training_set_drop_id': trainingSetDropId,
        'drop_number': dropNumber,
        'rep_type_actual': repType.apiValue,
        'rep_count_actual': repCount,
        'weight_kg_actual': weightKg,
        'side': side.apiValue,
      };
}

// ── PR celebration ────────────────────────────────────────────────────────────

/// A gold trophy bouncing in with [message], fading away after [duration].
/// Lets taps through to the page underneath.
class _PrCelebration extends StatelessWidget {
  final String message;

  static const duration = Duration(milliseconds: 1800);
  static const _gold = Color(0xFFF2B921);
  static const _goldLight = Color(0xFFFFE795);

  const _PrCelebration({required this.message});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final calm = MediaQuery.of(context).disableAnimations;
    Widget trophy = const Icon(Icons.emoji_events_rounded, size: 64, color: _gold);
    if (!calm) {
      trophy = trophy
          .animate()
          .scale(begin: const Offset(0.2, 0.2), duration: 650.ms, curve: Curves.elasticOut)
          .then(delay: 100.ms)
          .shimmer(duration: 700.ms, color: _goldLight);
    }
    Widget card = Material(
      color: cs.tertiaryContainer,
      elevation: 6,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            trophy,
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: text.titleMedium?.copyWith(color: cs.onTertiaryContainer, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
    if (!calm) {
      card = card
          .animate()
          .fadeIn(duration: 150.ms)
          .slideY(begin: 0.2, end: 0, duration: 300.ms, curve: Curves.easeOutBack)
          .then(delay: 1150.ms)
          .fadeOut(duration: 200.ms);
    }
    return IgnorePointer(
      child: SafeArea(
        child: Align(
          alignment: const Alignment(0, -0.4),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: card,
          ),
        ),
      ),
    );
  }
}

// ── Gold PR row ───────────────────────────────────────────────────────────────

/// A set that was a PR: gold-tinted with a small trophy. Shimmers twice when
/// it appears (not with reduced motion); the highlight stays.
class _GoldPrHighlight extends StatelessWidget {
  final Widget child;
  final bool showTrophy;

  const _GoldPrHighlight({required this.child, this.showTrophy = true});

  @override
  Widget build(BuildContext context) {
    const gold = _PrCelebration._gold;
    const light = _PrCelebration._goldLight;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final calm = MediaQuery.disableAnimationsOf(context);
    Widget box = Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: EdgeInsets.fromLTRB(showTrophy ? 8 : 0, showTrophy ? 4 : 0, showTrophy ? 6 : 0, 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(colors: [
          gold.withValues(alpha: dark ? 0.24 : 0.20),
          light.withValues(alpha: dark ? 0.08 : 0.32),
        ]),
        border: Border.all(color: gold.withValues(alpha: dark ? 0.65 : 0.8), width: 1.2),
      ),
      child: showTrophy
          ? Row(children: [
              Expanded(child: child),
              Padding(
                padding: const EdgeInsets.only(left: 6, bottom: 4),
                child: Icon(Icons.emoji_events_rounded,
                    color: gold, size: 18, semanticLabel: context.l10n.trainingLogNewPrShort),
              ),
            ])
          : child,
    );
    if (!calm) {
      box = box
          .animate()
          .shimmer(delay: 150.ms, duration: 1100.ms, color: light.withValues(alpha: 0.9))
          .then(delay: 500.ms)
          .shimmer(duration: 1100.ms, color: light.withValues(alpha: 0.9));
    }
    return box;
  }
}
