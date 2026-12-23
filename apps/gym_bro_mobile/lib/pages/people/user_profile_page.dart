import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/l10n.dart';
import '../../models/people.dart';
import '../../models/post.dart';
import '../../models/shared_content.dart';
import '../../models/social.dart';
import '../../services/api_service.dart';
import '../../services/auth_manager.dart';
import '../../utils/haptics.dart';
import '../../widgets/app_hero.dart';
import '../../widgets/open_url.dart';
import '../../widgets/person_tile.dart';
import '../../widgets/post_grid.dart';
import '../../widgets/profile_streak_row.dart';
import '../../widgets/share_sheet.dart';
import '../../widgets/skeleton.dart';
import '../../widgets/social_widgets.dart';
import '../chat/chat_launcher.dart';
import '../archive/archive_page.dart';
import '../business/business_profile_page.dart';
import '../feed/post_detail_page.dart';
import '../stories/highlights.dart';
import '../stories/story_tray.dart';
import '../stories/story_viewer_page.dart';
import 'blocked_users_page.dart';
import 'edit_social_profile_page.dart';
import 'muted_accounts_page.dart';
import 'people_common.dart';
import 'people_list_page.dart';
import 'profile_qr_page.dart';

const _kPostsPageSize = 30;

/// Instagram-like profile of any user, including me.
class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key, required this.userId, this.avatarHero});

  /// users.id of the person to show (may be me).
  final String userId;

  /// The avatar the user tapped to get here; it flies into the header.
  final AvatarHeroInfo? avatarHero;
  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  final _api = ApiService();
  final _highlights = GlobalKey<HighlightsRowState>();

  PublicProfile? _profile;
  Relationship? _rel;
  bool _loading = true;
  String? _error;

  List<Post> _posts = [];
  int _postsPage = 0;
  bool _postsHasMore = false;
  bool _postsLoading = false;
  bool _postsLoadingMore = false;
  bool _postsPrivate = false;
  String? _postsError;

  /// 0 = their posts, 1 = posts they're tagged in.
  int _tab = 0;
  List<Post> _tagged = [];
  int _taggedPage = 0;
  bool _taggedHasMore = false;
  bool _taggedLoaded = false;
  bool _taggedLoading = false;
  bool _taggedLoadingMore = false;
  String? _taggedError;

  bool _actionBusy = false;
  int _refreshGen = 0;

  bool get _isMe => _profile?.isMe ?? widget.userId == AuthManager.instance.profile?.id;
  bool get _blocked => _rel?.blocked ?? false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  /// Their live stories (the avatar ring), then the profile again for the ring.
  Future<void> _openStories(PublicProfile p) async {
    await openUserStories(context, [
      SocialUser(id: p.id, username: p.username, name: p.name, lastName: p.lastName, avatarUrl: p.avatarUrl, streakTier: p.streakTier),
    ]);
    if (mounted) _load();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final token = await AuthManager.instance.getValidToken();
      final profile = await _api.getProfile(token, widget.userId);
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _rel = profile.relationship;
        _loading = false;
      });
      _taggedLoaded = false;
      await Future.wait([_loadPosts(), if (_tab == 1) _loadTagged()]);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = peopleErrorText(e);
        _loading = false;
      });
    }
  }

  void _switchTab(int tab) {
    if (tab == _tab) return;
    setState(() => _tab = tab);
    if (tab == 1 && !_taggedLoaded && !_taggedLoading) _loadTagged();
  }

  Future<void> _loadTagged() async {
    final profile = _profile;
    if (profile == null || !profile.canViewContent || _blocked) return;
    setState(() {
      _taggedLoading = true;
      _taggedError = null;
    });
    try {
      final token = await AuthManager.instance.getValidToken();
      final posts = await _api.getTaggedPosts(token, profile.id, pageSize: _kPostsPageSize);
      if (!mounted) return;
      setState(() {
        _tagged = posts;
        _taggedPage = 0;
        _taggedHasMore = posts.length >= _kPostsPageSize;
        _taggedLoaded = true;
      });
    } on PrivateAccountException {
      if (!mounted) return;
      setState(() {
        _tagged = [];
        _postsPrivate = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _taggedError = peopleErrorText(e));
    } finally {
      if (mounted) setState(() => _taggedLoading = false);
    }
  }

  Future<void> _loadMoreTagged() async {
    final profile = _profile;
    if (profile == null || !_taggedHasMore || _taggedLoadingMore || _taggedLoading) return;
    setState(() => _taggedLoadingMore = true);
    try {
      final token = await AuthManager.instance.getValidToken();
      final posts = await _api.getTaggedPosts(token, profile.id, page: _taggedPage + 1, pageSize: _kPostsPageSize);
      if (!mounted) return;
      final seen = _tagged.map((p) => p.id).toSet();
      setState(() {
        _tagged = [..._tagged, ...posts.where((p) => !seen.contains(p.id))];
        _taggedPage++;
        _taggedHasMore = posts.length >= _kPostsPageSize;
      });
    } catch (_) {
      // Retried on the next scroll.
    } finally {
      if (mounted) setState(() => _taggedLoadingMore = false);
    }
  }

  /// Re-reads the profile after a relationship change (counts, visibility).
  Future<void> _refreshProfile() async {
    final gen = ++_refreshGen;
    try {
      final token = await AuthManager.instance.getValidToken();
      final profile = await _api.getProfile(token, widget.userId);
      if (!mounted || gen != _refreshGen) return;
      final couldView = _profile?.canViewContent ?? false;
      setState(() {
        _profile = profile;
        _rel = profile.relationship;
      });
      if (profile.canViewContent != couldView || _blocked) await _loadPosts();
    } catch (_) {
      // The optimistic state stays; pull-to-refresh recovers.
    }
  }

  Future<void> _loadPosts() async {
    final profile = _profile;
    if (profile == null) return;
    if (!profile.canViewContent || _blocked) {
      setState(() {
        _posts = [];
        _postsHasMore = false;
        _postsPrivate = !profile.canViewContent;
        _postsError = null;
      });
      return;
    }
    setState(() {
      _postsLoading = true;
      _postsError = null;
    });
    try {
      final token = await AuthManager.instance.getValidToken();
      final posts = await _api.getUserPosts(token, profile.id, pageSize: _kPostsPageSize);
      if (!mounted) return;
      setState(() {
        _posts = posts;
        _postsPage = 0;
        _postsHasMore = posts.length >= _kPostsPageSize;
        _postsPrivate = false;
      });
    } on PrivateAccountException {
      if (!mounted) return;
      setState(() {
        _posts = [];
        _postsPrivate = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _postsError = peopleErrorText(e));
    } finally {
      if (mounted) setState(() => _postsLoading = false);
    }
  }

  Future<void> _loadMorePosts() async {
    final profile = _profile;
    if (profile == null || !_postsHasMore || _postsLoadingMore || _postsLoading) return;
    setState(() => _postsLoadingMore = true);
    try {
      final token = await AuthManager.instance.getValidToken();
      final posts = await _api.getUserPosts(token, profile.id, page: _postsPage + 1, pageSize: _kPostsPageSize);
      if (!mounted) return;
      final seen = _posts.map((p) => p.id).toSet();
      setState(() {
        _posts = [..._posts, ...posts.where((p) => !seen.contains(p.id))];
        _postsPage++;
        _postsHasMore = posts.length >= _kPostsPageSize;
      });
    } catch (_) {
      // Retried on the next scroll.
    } finally {
      if (mounted) setState(() => _postsLoadingMore = false);
    }
  }

  void _onRelationshipChanged(Relationship rel) => setState(() => _rel = rel);

  void _onRelationshipSettled(Relationship _) => _refreshProfile();

  // ── Actions ──────────────────────────────────────────────────────────────

  Future<void> _copyUsername() async {
    final profile = _profile;
    if (profile == null) return;
    await Clipboard.setData(ClipboardData(text: '@${profile.username}'));
    if (!mounted) return;
    showPeopleSnack(context, context.l10n.peopleUsernameCopied);
  }

  Future<void> _mutate(Future<Relationship?> Function(String token) call, {String? successMessage}) async {
    if (_actionBusy) return;
    setState(() => _actionBusy = true);
    try {
      final token = await AuthManager.instance.getValidToken();
      final rel = await call(token);
      if (!mounted) return;
      if (rel != null) setState(() => _rel = rel);
      if (successMessage != null) showPeopleSnack(context, successMessage);
      await _refreshProfile();
    } catch (e) {
      if (!mounted) return;
      showPeopleSnack(context, peopleErrorText(e));
    } finally {
      if (mounted) setState(() => _actionBusy = false);
    }
  }

  Future<void> _block() async {
    final profile = _profile!;
    final l10n = context.l10n;
    final ok = await confirmPeopleAction(
      context,
      title: l10n.peopleBlockTitle(profile.username),
      body: l10n.peopleBlockBody,
      confirmLabel: l10n.peopleBlock,
      destructive: true,
    );
    if (!ok || !mounted) return;
    await _mutate((t) => _api.block(t, profile.id), successMessage: l10n.peopleBlockedSnack(profile.username));
  }

  Future<void> _unblock() async {
    final profile = _profile!;
    await _mutate(
      (t) => _api.unblock(t, profile.id),
      successMessage: context.l10n.peopleUnblockedSnack(profile.username),
    );
  }

  Future<void> _removeFollower() async {
    final profile = _profile!;
    final l10n = context.l10n;
    final ok = await confirmPeopleAction(
      context,
      title: l10n.peopleRemoveFollowerTitle(profile.username),
      body: l10n.peopleRemoveFollowerBody,
      confirmLabel: l10n.peopleRemove,
      destructive: true,
    );
    if (!ok || !mounted) return;
    await _mutate((t) => _api.removeFollower(t, profile.id));
  }

  Future<void> _openEdit() async {
    await Navigator.of(context).push<void>(MaterialPageRoute(builder: (_) => const EditSocialProfilePage()));
    if (mounted) _load();
  }

  void _openList(PeopleListTab tab) {
    final profile = _profile;
    if (profile == null) return;
    Navigator.of(context).push<void>(MaterialPageRoute(
      builder: (_) => PeopleListPage(userId: profile.id, initialTab: tab, title: '@${profile.username}'),
    ));
  }

  void _openPost(Post post) {
    // Deleted or archived from the detail page: it leaves the grid.
    void drop() {
      if (!mounted) return;
      setState(() {
        _posts = _posts.where((p) => p.id != post.id).toList();
        _tagged = _tagged.where((p) => p.id != post.id).toList();
      });
    }

    Navigator.of(context).push<void>(MaterialPageRoute(
      builder: (_) => PostDetailPage(postId: post.id, initial: post, heroScope: 'grid', onDeleted: drop, onArchived: drop),
    ));
  }

  Future<void> _openMute() async {
    final p = _profile;
    if (p == null) return;
    final result = await showMuteSheet(context, person: p.summary, current: p.muted ?? const MuteSettings());
    if (result != null && mounted) _load();
  }

  Future<void> _toggleCloseFriend() async {
    final p = _profile;
    if (p == null) return;
    final l10n = context.l10n;
    final add = !p.isCloseFriend;
    try {
      final token = await AuthManager.instance.getValidToken();
      await _api.setCloseFriend(token, p.id, add);
      if (!mounted) return;
      showPeopleSnack(context, add ? l10n.profileExtrasCloseFriendAdded(p.username) : l10n.profileExtrasCloseFriendRemoved(p.username));
      _load();
    } catch (e) {
      if (mounted) showPeopleSnack(context, peopleErrorText(e));
    }
  }

  void _openQr() {
    final p = _profile;
    if (p == null) return;
    Navigator.of(context).push<void>(MaterialPageRoute(builder: (_) => ProfileQrPage(profile: p)));
  }

  void _onMenu(String action) {
    switch (action) {
      case 'qr':
        _openQr();
      case 'muted':
        Navigator.of(context).push<void>(MaterialPageRoute(builder: (_) => const MutedAccountsPage()));
      case 'mute':
        _openMute();
      case 'close_friend':
        _toggleCloseFriend();
      case 'copy':
        _copyUsername();
      case 'edit':
        _openEdit();
      case 'archive':
        Navigator.of(context).push<void>(MaterialPageRoute(builder: (_) => const ArchivePage()));
      case 'share':
        final p = _profile!;
        showShareSheet(
          context,
          ShareRequest.of(ShareKind.user, p.id, title: p.fullName.isNotEmpty ? p.fullName : '@${p.username}', preview: PostAttachment({'avatar_url': ?p.avatarUrl})),
        );
      case 'blocked':
        Navigator.of(context).push<void>(MaterialPageRoute(builder: (_) => const BlockedUsersPage()));
      case 'remove_follower':
        _removeFollower();
      case 'block':
        _block();
      case 'unblock':
        _unblock();
      case 'report':
        final p = _profile!;
        showReportUserSheet(context, userId: p.id, username: p.username);
    }
  }

  // ── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profile = _profile;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: profile == null ? null : Text('@${profile.username}'),
        actions: [
          if (profile != null)
            PopupMenuButton<String>(
              tooltip: l10n.peopleMoreOptions,
              onSelected: _onMenu,
              itemBuilder: (_) => [
                if (_isMe) ...[
                  PopupMenuItem(value: 'edit', child: Text(l10n.peopleEditProfile)),
                  PopupMenuItem(value: 'archive', child: Text(l10n.archiveTitle)),
                  PopupMenuItem(value: 'blocked', child: Text(l10n.peopleBlockedUsers)),
                  PopupMenuItem(value: 'muted', child: Text(l10n.profileExtrasMutedAccounts)),
                ],
                PopupMenuItem(value: 'share', child: Text(l10n.shareProfileAction)),
                if (_isMe) PopupMenuItem(value: 'qr', child: Text(l10n.profileExtrasQrTitle)),
                PopupMenuItem(value: 'copy', child: Text(l10n.peopleCopyUsername)),
                if (!_isMe && !_blocked) ...[
                  PopupMenuItem(
                    value: 'close_friend',
                    child: Text(profile.isCloseFriend ? l10n.profileExtrasRemoveCloseFriend : l10n.profileExtrasAddCloseFriend),
                  ),
                  PopupMenuItem(
                    value: 'mute',
                    child: Text((profile.muted?.any ?? false) ? l10n.profileExtrasMutedMenu : l10n.profileExtrasMuteMenu),
                  ),
                ],
                if (!_isMe) ...[
                  if (_rel?.followedBy == FollowState.accepted && !_blocked)
                    PopupMenuItem(value: 'remove_follower', child: Text(l10n.peopleRemoveFollower)),
                  PopupMenuItem(
                    value: _blocked ? 'unblock' : 'block',
                    child: Text(
                      _blocked ? l10n.peopleUnblock : l10n.peopleBlock,
                      style: _blocked ? null : TextStyle(color: cs.error),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'report',
                    child: Text(l10n.peopleReport, style: TextStyle(color: cs.error)),
                  ),
                ],
              ],
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final l10n = context.l10n;
    final profile = _profile;
    if (_loading) return _buildLoading();
    if (profile == null) {
      return RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            const SizedBox(height: 48),
            PeopleMessageState(
              icon: Icons.person_off_outlined,
              message: l10n.peopleProfileUnavailable,
              body: _error,
              action: OutlinedButton.icon(
                onPressed: () {
                  setState(() => _loading = true);
                  _load();
                },
                icon: const Icon(Icons.refresh),
                label: Text(l10n.commonRetry),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => Haptics.refreshed(
        () => Future.wait([_load(), if (_highlights.currentState != null) _highlights.currentState!.refresh()]),
      ),
      child: NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (n.metrics.pixels > n.metrics.maxScrollExtent - 600) _tab == 0 ? _loadMorePosts() : _loadMoreTagged();
          return false;
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(profile)),
            if (profile.canViewContent && !_blocked && !_postsPrivate)
              SliverToBoxAdapter(child: _buildTabs())
            else
              const SliverToBoxAdapter(child: Divider(height: 1)),
            ..._buildContent(profile),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildContent(PublicProfile profile) {
    final l10n = context.l10n;
    if (_blocked) {
      return [
        SliverToBoxAdapter(
          child: PeopleMessageState(
            icon: Icons.block,
            message: l10n.peopleBlockedStateTitle,
            body: l10n.peopleBlockedStateBody,
            action: FilledButton(onPressed: _actionBusy ? null : _unblock, child: Text(l10n.peopleUnblock)),
          ),
        ),
      ];
    }
    if (!profile.canViewContent || _postsPrivate) {
      final requested = _rel?.following == FollowState.pending;
      return [
        SliverToBoxAdapter(
          child: PeopleMessageState(
            icon: Icons.lock_outline,
            message: l10n.peoplePrivateTitle,
            body: requested ? l10n.peoplePrivateRequestedBody : l10n.peoplePrivateBody,
          ),
        ),
      ];
    }
    if (_tab == 1) return _buildTagged();
    if (_postsLoading && _posts.isEmpty) {
      return const [SliverToBoxAdapter(child: Skeleton(child: SkeletonGrid()))];
    }
    if (_postsError != null && _posts.isEmpty) {
      return [SliverToBoxAdapter(child: PeopleErrorState(message: _postsError!, onRetry: _loadPosts))];
    }
    if (_posts.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: PeopleMessageState(icon: Icons.photo_camera_outlined, message: l10n.peopleNoPosts),
        ),
      ];
    }
    return [
      SliverPostGrid(posts: _posts, onTap: _openPost, heroScope: 'grid'),
      if (_postsLoadingMore)
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))),
          ),
        ),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
    ];
  }

  /// The first load: the header's shape (with the tapped avatar already in
  /// place, so its hero lands) over a placeholder grid.
  Widget _buildLoading() {
    final hero = widget.avatarHero;
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Row(
            children: [
              hero == null
                  ? const Skeleton(child: SkeletonCircle(size: 84))
                  : AppHero(tag: hero.tag, child: UserAvatar(url: hero.url, initials: hero.initials, radius: 42)),
              const SizedBox(width: 12),
              Expanded(
                child: Skeleton(
                  child: Row(
                    children: [
                      for (var i = 0; i < 4; i++)
                        const Expanded(
                          child: Column(
                            children: [
                              SkeletonBox(width: 28, height: 18),
                              SizedBox(height: 6),
                              SkeletonBox(width: 44, height: 10),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const Skeleton(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonLine(widthFactor: 0.45, height: 14),
                SizedBox(height: 8),
                SkeletonLine(widthFactor: 0.8, height: 11),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: SkeletonBox(height: 36, radius: 10)),
                    SizedBox(width: 8),
                    Expanded(child: SkeletonBox(height: 36, radius: 10)),
                  ],
                ),
              ],
            ),
          ),
        ),
        const Skeleton(child: SkeletonGrid()),
      ],
    );
  }

  /// Grid / tagged switch under the header (Instagram).
  Widget _buildTabs() {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    Widget tab(int i, IconData icon, IconData selectedIcon, String label) {
      final selected = _tab == i;
      return Expanded(
        child: Semantics(
          selected: selected,
          button: true,
          label: label,
          excludeSemantics: true,
          child: InkWell(
            onTap: () => _switchTab(i),
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: selected ? cs.onSurface : cs.outlineVariant, width: selected ? 1.5 : 0.5)),
              ),
              child: Icon(selected ? selectedIcon : icon, color: selected ? cs.onSurface : cs.onSurfaceVariant),
            ),
          ),
        ),
      );
    }

    return Row(children: [
      tab(0, Icons.grid_on_outlined, Icons.grid_on, l10n.peoplePosts),
      tab(1, Icons.person_pin_outlined, Icons.person_pin, l10n.tagsTabTagged),
    ]);
  }

  List<Widget> _buildTagged() {
    final l10n = context.l10n;
    if (_taggedLoading && _tagged.isEmpty) {
      return const [SliverToBoxAdapter(child: Skeleton(child: SkeletonGrid()))];
    }
    if (_taggedError != null && _tagged.isEmpty) {
      return [SliverToBoxAdapter(child: PeopleErrorState(message: _taggedError!, onRetry: _loadTagged))];
    }
    if (_tagged.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: PeopleMessageState(
            icon: Icons.person_pin_outlined,
            message: _isMe ? l10n.tagsNoTaggedMe : l10n.tagsNoTagged,
          ),
        ),
      ];
    }
    return [
      SliverPostGrid(posts: _tagged, onTap: _openPost, showPinned: false, heroScope: 'grid'),
      if (_taggedLoadingMore)
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))),
          ),
        ),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
    ];
  }

  Widget _buildHeader(PublicProfile p) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final locked = !p.canViewContent || _blocked;
    final activeText = lastActiveText(l10n, p.lastActiveAt);
    final initials = p.summary.initials;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StoryRingAvatar(
                radius: 42,
                ring: StoryRingAvatar.ringFor(hasStory: p.hasStory, hasUnseen: p.hasUnseenStory),
                onTap: p.hasStory ? () => _openStories(p) : null,
                child: AppHero(
                  tag: widget.avatarHero?.tag,
                  child: UserAvatar(url: p.avatarUrl, initials: initials, radius: 42, online: isActiveNow(p.lastActiveAt), streakTier: p.streakTier),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Row(
                  children: [
                    _CountTile(count: p.counts.posts, label: l10n.peoplePostsLabel(p.counts.posts)),
                    _CountTile(
                      count: p.counts.followers,
                      label: l10n.peopleFollowersLabel(p.counts.followers),
                      locked: locked,
                      onTap: () => _openList(PeopleListTab.followers),
                    ),
                    _CountTile(
                      count: p.counts.following,
                      label: l10n.peopleFollowing,
                      locked: locked,
                      onTap: () => _openList(PeopleListTab.following),
                    ),
                    _CountTile(
                      count: p.counts.friends,
                      label: l10n.peopleFriendsLabel(p.counts.friends),
                      locked: locked,
                      onTap: () => _openList(PeopleListTab.friends),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(p.fullName.isEmpty ? p.username : p.fullName, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              if (p.isPrivate) Icon(Icons.lock_outline, size: 16, color: cs.onSurfaceVariant, semanticLabel: l10n.peopleLocked),
            ],
          ),
          // "Trainer" / "Trainer at A, B" and "Owner of X, Y" (staff roles are never shown).
          if (p.trainerAt.isNotEmpty)
            _AffiliationLine(icon: Icons.sports_outlined, label: l10n.rolesMiscTrainerAt, businesses: p.trainerAt)
          else if (p.isTrainer)
            _AffiliationLine(icon: Icons.sports_outlined, label: l10n.rolesMiscTrainer),
          if (p.ownerOf.isNotEmpty)
            _AffiliationLine(icon: Icons.storefront_outlined, label: l10n.rolesMiscOwnerOf, businesses: p.ownerOf),
          if (activeText != null) ...[
            const SizedBox(height: 2),
            Text(
              activeText,
              style: text.bodySmall?.copyWith(
                color: isActiveNow(p.lastActiveAt) ? cs.primary : cs.onSurfaceVariant,
              ),
            ),
          ],
          if (p.bio != null && p.bio!.trim().isNotEmpty) ...[
            const SizedBox(height: 6),
            _ExpandableBio(text: p.bio!.trim()),
          ],
          if (!_blocked) ProfileStreakRow(key: ValueKey('streak-$_refreshGen'), userId: p.id, isMe: _isMe),
          if (p.website != null && !locked) ...[
            const SizedBox(height: 4),
            InkWell(
              onTap: () => openExternalUrl(context, p.website!),
              child: Row(
                children: [
                  Icon(Icons.link, size: 16, color: cs.primary),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      p.websiteLabel!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(color: cs.primary, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (p.interests.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final i in p.interests)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: BorderRadius.circular(14)),
                    child: Text(interestLabel(l10n, i), style: text.labelMedium),
                  ),
              ],
            ),
          ],
          if (p.gyms.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.fitness_center, size: 16, color: cs.onSurfaceVariant),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l10n.peopleTrainsAt(p.gyms.map((g) => g.name).join(', ')),
                    style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ),
              ],
            ),
          ],
          if (!_isMe && !_blocked && p.mutualFriendCount > 0 && p.mutualFriendsPreview.isNotEmpty) ...[
            const SizedBox(height: 10),
            _MutualFriendsLine(profile: p, onTap: () => _openList(PeopleListTab.mutual)),
          ],
          const SizedBox(height: 14),
          if (_isMe) _buildMyActions() else if (!_blocked) _buildActions(p),
          if (!locked) ...[
            const SizedBox(height: 12),
            HighlightsRow(key: _highlights, userId: p.id, isMe: _isMe),
          ],
        ],
      ),
    );
  }

  Widget _buildMyActions() {
    final l10n = context.l10n;
    final style = FilledButton.styleFrom(
      minimumSize: const Size(0, 40),
      visualDensity: VisualDensity.compact,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
    return Row(
      children: [
        Expanded(child: FilledButton.tonal(onPressed: _openEdit, style: style, child: Text(l10n.peopleEditProfile))),
        const SizedBox(width: 8),
        Expanded(child: FilledButton.tonal(onPressed: _openQr, style: style, child: Text(l10n.peopleShare))),
      ],
    );
  }

  Widget _buildActions(PublicProfile p) {
    final l10n = context.l10n;
    final person = p.summary;
    final rel = _rel;
    final status = p.messageStatus;
    return Row(
      children: [
        Expanded(
          child: RelationshipButton(
            person: person,
            relationship: rel,
            dense: false,
            onChanged: _onRelationshipChanged,
            onSettled: _onRelationshipSettled,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: FriendButton(
            person: person,
            relationship: rel,
            onChanged: _onRelationshipChanged,
            onSettled: _onRelationshipSettled,
          ),
        ),
        if (status != null) ...[
          const SizedBox(width: 8),
          Expanded(
            child: Tooltip(
              message: status == 'request' ? l10n.peopleMessageRequestHint : l10n.peopleMessage,
              child: OutlinedButton(
                onPressed: () => openDirectChat(context, p.id),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 40),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(l10n.peopleMessage, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ── Header pieces ─────────────────────────────────────────────────────────────

class _CountTile extends StatelessWidget {
  const _CountTile({required this.count, required this.label, this.onTap, this.locked = false});

  final int count;
  final String label;
  final VoidCallback? onTap;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final enabled = onTap != null && !locked;
    return Expanded(
      child: Semantics(
        button: enabled,
        label: '$count $label',
        excludeSemantics: true,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('$count', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    if (locked && onTap != null) ...[
                      const SizedBox(width: 2),
                      Icon(Icons.lock_outline, size: 12, color: cs.onSurfaceVariant),
                    ],
                  ],
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExpandableBio extends StatefulWidget {
  const _ExpandableBio({required this.text});
  final String text;

  @override
  State<_ExpandableBio> createState() => _ExpandableBioState();
}

class _ExpandableBioState extends State<_ExpandableBio> {
  static const _collapsedLines = 3;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium;
    final cs = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: widget.text, style: style),
          maxLines: _collapsedLines,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout(maxWidth: constraints.maxWidth);
        final overflows = painter.didExceedMaxLines;
        painter.dispose();
        return GestureDetector(
          onTap: overflows ? () => setState(() => _expanded = !_expanded) : null,
          child: AnimatedSize(
            duration: const Duration(milliseconds: 180),
            alignment: Alignment.topCenter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.text,
                  style: style,
                  maxLines: _expanded ? null : _collapsedLines,
                  overflow: _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
                ),
                if (overflows)
                  Text(
                    _expanded ? l10n.peopleBioLess : l10n.peopleBioMore,
                    style: style?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// One "Trainer at …" / "Owner of …" line; each business opens its profile.
class _AffiliationLine extends StatelessWidget {
  const _AffiliationLine({required this.icon, required this.label, this.businesses = const []});

  final IconData icon;
  final String label;
  final List<BusinessRef> businesses;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant);
    final linkStyle = style?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w600);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, size: 16, color: cs.onSurfaceVariant),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(businesses.isEmpty ? label : '$label ', style: style),
                for (var i = 0; i < businesses.length; i++)
                  Semantics(
                    link: true,
                    child: InkWell(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(builder: (_) => BusinessProfilePage(businessId: businesses[i].id)),
                      ),
                      child: Text(i < businesses.length - 1 ? '${businesses[i].name}, ' : businesses[i].name, style: linkStyle),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MutualFriendsLine extends StatelessWidget {
  const _MutualFriendsLine({required this.profile, required this.onTap});

  final PublicProfile profile;
  final VoidCallback onTap;

  String _first(PersonSummary p) => p.name.isNotEmpty ? p.name : '@${p.username}';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final preview = profile.mutualFriendsPreview;
    final count = profile.mutualFriendCount;
    final String line;
    if (count <= 1 || preview.length < 2) {
      line = l10n.peopleMutualFriendsOne(_first(preview.first));
    } else if (count == 2) {
      line = l10n.peopleMutualFriendsTwo(_first(preview[0]), _first(preview[1]));
    } else {
      line = l10n.peopleMutualFriendsMore(count - 2, _first(preview[0]), _first(preview[1]));
    }
    final avatars = preview.take(3).toList();
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            SizedBox(
              width: 14.0 * avatars.length + 14,
              height: 28,
              child: Stack(
                children: [
                  for (var i = 0; i < avatars.length; i++)
                    Positioned(
                      left: 14.0 * i,
                      child: Container(
                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: cs.surface, width: 2)),
                        child: UserAvatar(url: avatars[i].avatarUrl, initials: avatars[i].initials, radius: 12),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                line,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
