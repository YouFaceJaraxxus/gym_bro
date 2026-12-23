// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get accessOpenHint => 'Otvori';

  @override
  String get accessPrivate => 'Privatno · više nemaš pristup';

  @override
  String get accessUnavailable => 'Više nije dostupno · obrisano je';

  @override
  String get adminDbAddRow => 'Dodaj red';

  @override
  String adminDbDeleteAction(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obriši $count redova',
      few: 'Obriši $count reda',
      one: 'Obriši 1 red',
    );
    return '$_temp0';
  }

  @override
  String adminDbDeleteMessage(String table) {
    return 'Ovo se ne može poništiti. Upišite naziv tabele ($table) za potvrdu.';
  }

  @override
  String get adminDbDeleteRow => 'Obriši red';

  @override
  String adminDbDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obrisati $count redova?',
      few: 'Obrisati $count reda?',
      one: 'Obrisati ovaj red?',
    );
    return '$_temp0';
  }

  @override
  String get adminDbDeleteUserNote => 'Briše se i njihov nalog za prijavu.';

  @override
  String adminDbDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obrisano $count redova',
      few: 'Obrisana $count reda',
      one: 'Obrisan 1 red',
    );
    return '$_temp0';
  }

  @override
  String adminDbFilterTables(int count) {
    return 'Filtriraj $count tabela';
  }

  @override
  String get adminDbForce => 'Obriši i ono što smeta';

  @override
  String adminDbForceHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count redova',
      few: '$count reda',
      one: '1 red',
    );
    return 'Prvo briše te redove i sve ispod njih: ukupno $_temp0 pored ovog.';
  }

  @override
  String get adminDbHasDefault => 'prazno = podrazumevano';

  @override
  String get adminDbImpactBlocking =>
      'Smeta (brisanje se odbija dok ovo postoji)';

  @override
  String adminDbImpactDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count redova',
      few: '$count reda',
      one: '1 red',
    );
    return 'Briše se zajedno ($_temp0)';
  }

  @override
  String get adminDbImpactIntro =>
      'Brisanje ovog reda utiče i na druge podatke:';

  @override
  String get adminDbImpactNothing => 'Ništa drugo ne upućuje na ovaj red.';

  @override
  String get adminDbImpactNulled => 'Ostaje, veza se prazni';

  @override
  String get adminDbImpactTitle => 'Pre brisanja';

  @override
  String get adminDbInsert => 'Dodaj';

  @override
  String get adminDbInserted => 'Red je dodat';

  @override
  String get adminDbInvalidJson => 'Nije ispravan JSON';

  @override
  String get adminDbLoadMore => 'Učitaj još';

  @override
  String get adminDbNeedsJsonArray =>
      'Potreban je JSON niz, npr. [\"a\", \"b\"]';

  @override
  String adminDbNewRow(String table) {
    return 'Novi red: $table';
  }

  @override
  String get adminDbOnDeleteCascade => 'brišu se zajedno';

  @override
  String get adminDbOnDeleteRestrict => 'sprečavaju brisanje';

  @override
  String get adminDbOnDeleteSetNull => 'prazne se pri brisanju';

  @override
  String adminDbOpenReferenced(String table) {
    return 'Otvori u $table';
  }

  @override
  String adminDbRefSummary(int count, String action) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count redova',
      few: '$count reda',
      one: '1 red',
    );
    return '$_temp0 · $action';
  }

  @override
  String get adminDbReferencedBy => 'Povezano iz';

  @override
  String get adminDbReviewSubtitle =>
      'Potvrdite da su nove teretane i prodavnice stvarne';

  @override
  String get adminDbSave => 'Sačuvaj';

  @override
  String get adminDbSaved => 'Sačuvano';

  @override
  String get adminDbSearchRows => 'Pretraži tekstualne kolone ili nalepi id';

  @override
  String get adminDbSetNull => 'Postavi na NULL';

  @override
  String get adminDbSetValue => 'Unesi vrednost';

  @override
  String adminDbShowing(int shown, int total) {
    return 'Prikazano $shown od $total';
  }

  @override
  String adminDbTableSummary(int rows, int columns) {
    String _temp0 = intl.Intl.pluralLogic(
      rows,
      locale: localeName,
      other: '$rows redova',
      few: '$rows reda',
      one: '1 red',
    );
    return '$_temp0 · $columns kolona';
  }

  @override
  String get adminDbTitle => 'Baza podataka';

  @override
  String get adminDbWarning =>
      'Direktno menjate žive podatke. Izmene zaobilaze provere aplikacije i ne mogu se poništiti; svaka izmena se beleži.';

  @override
  String get appTitle => 'Gym Bro';

  @override
  String archiveDayLabel(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
      zero: 'ništa',
    );
    return '$day, $_temp0';
  }

  @override
  String get archiveLoadFailed => 'Nije moguće učitati arhivu';

  @override
  String get archiveNextMonth => 'Sledeći mesec';

  @override
  String archiveNoPosts(String month) {
    return 'Nema arhiviranih objava iz perioda: $month';
  }

  @override
  String archiveNoStories(String month) {
    return 'Nema priča u periodu: $month';
  }

  @override
  String archiveNothingOnDay(String day) {
    return 'Ništa za $day';
  }

  @override
  String get archiveOnlyYou => 'Samo ti vidiš svoju arhivu.';

  @override
  String get archivePostAction => 'Arhiviraj';

  @override
  String get archivePostArchived =>
      'Objava je arhivirana. Sada je vidiš samo ti.';

  @override
  String get archivePostBanner => 'Arhivirano — samo ti vidiš ovu objavu';

  @override
  String get archivePostRestored => 'Objava je ponovo na tvom profilu';

  @override
  String get archivePostUnarchive => 'Prikaži na profilu';

  @override
  String get archivePostsHint =>
      'Arhivirane objave su skrivene sa profila i iz feeda dok ih ponovo ne prikažeš.';

  @override
  String get archivePrevMonth => 'Prethodni mesec';

  @override
  String get archiveStoriesHint => 'Priče ostaju ovde i posle svoja 24 sata.';

  @override
  String get archiveStoryLive => 'Aktivna';

  @override
  String get archiveStoryShared => 'Podeljeno u priči';

  @override
  String get archiveStoryText => 'Tekstualna priča';

  @override
  String get archiveSubtitle => 'Tvoje priče i arhivirane objave';

  @override
  String get archiveTabPosts => 'Objave';

  @override
  String get archiveTabStories => 'Priče';

  @override
  String get archiveTitle => 'Arhiva';

  @override
  String get archiveViewCalendar => 'Kalendar';

  @override
  String get archiveViewList => 'Lista';

  @override
  String archiveWholeMonth(String month) {
    return 'Ceo mesec: $month';
  }

  @override
  String bodyChangeInRange(String range) {
    return 'za $range';
  }

  @override
  String bodyChangeSince(String date) {
    return 'od $date';
  }

  @override
  String get bodyCompareAfter => 'Posle';

  @override
  String get bodyCompareBefore => 'Pre';

  @override
  String bodyCompareDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      few: '$count dana',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String bodyCompareDiff(String change, String span) {
    return '$change za $span';
  }

  @override
  String bodyComparePick(String which) {
    return '$which: izaberi fotografiju';
  }

  @override
  String get bodyCompareSliderLabel => 'Razdelnik pre i posle';

  @override
  String get bodyCompareSwap => 'Zameni pre i posle';

  @override
  String get bodyCompareTitle => 'Uporedi';

  @override
  String bodyCompareWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nedelja',
      few: '$count nedelje',
      one: '$count nedelju',
    );
    return '$_temp0';
  }

  @override
  String get bodyGoalEditTitle => 'Izmeni ciljnu težinu';

  @override
  String bodyGoalEtaFlat(String goal) {
    return 'Tvoj trend miruje, pa još nema datuma za $goal.';
  }

  @override
  String bodyGoalEtaNoData(String goal) {
    return 'Izmeri se nekoliko puta tokom nedelju-dve da vidiš kada ćeš stići do $goal.';
  }

  @override
  String bodyGoalEtaOnTrack(String rate, String goal, String date) {
    return 'Sa $rate nedeljno stići ćeš do $goal oko $date.';
  }

  @override
  String bodyGoalEtaReached(String goal) {
    return 'Stigao si do cilja od $goal. Svaka čast!';
  }

  @override
  String bodyGoalEtaTooFar(String rate, String goal) {
    return 'Sa $rate nedeljno, $goal je dalje od tri godine.';
  }

  @override
  String bodyGoalEtaWrongWay(String rate, String goal) {
    return 'Sa $rate nedeljno udaljavaš se od cilja $goal. Male, stalne promene se sabiraju.';
  }

  @override
  String get bodyGoalFieldLabel => 'Ciljna težina';

  @override
  String bodyGoalInvalid(String min, String max) {
    return 'Unesi cilj između $min i $max';
  }

  @override
  String bodyGoalLineLabel(String value) {
    return 'Cilj $value';
  }

  @override
  String get bodyGoalRemove => 'Ukloni cilj';

  @override
  String get bodyGoalSetHint =>
      'Vidi liniju cilja na grafikonu i kada ćeš stići do nje';

  @override
  String get bodyGoalSetTitle => 'Postavi ciljnu težinu';

  @override
  String get bodyGoalSheetHelp =>
      'Nacrtaćemo je na grafikonu i proceniti kada ćeš stići do nje.';

  @override
  String bodyGoalSheetHelpCurrent(String current) {
    return 'Tvoj trend težine je $current. Nacrtaćemo cilj na grafikonu i proceniti kada ćeš stići do njega.';
  }

  @override
  String bodyGoalToGo(String value) {
    return 'još $value';
  }

  @override
  String bodyLastWeighIn(String value, String date) {
    return 'Poslednje merenje $value · $date';
  }

  @override
  String get bodyLegendGoal => 'Cilj';

  @override
  String get bodyLegendTrend => 'Trend';

  @override
  String get bodyLegendWeighIns => 'Merenja';

  @override
  String get bodyMetricArm => 'Ruka';

  @override
  String get bodyMetricBodyFat => 'Masnoća';

  @override
  String get bodyMetricChest => 'Grudi';

  @override
  String get bodyMetricHips => 'Kukovi';

  @override
  String get bodyMetricNeck => 'Vrat';

  @override
  String get bodyMetricThigh => 'Butina';

  @override
  String get bodyMetricWaist => 'Struk';

  @override
  String get bodyNeedAnyValue => 'Unesi težinu, masnoću ili bar jednu meru';

  @override
  String get bodyPhotoAdd => 'Dodaj fotografiju';

  @override
  String get bodyPhotoAddTitle => 'Nova fotografija napretka';

  @override
  String get bodyPhotoDeleteMessage => 'Fotografija će biti trajno uklonjena.';

  @override
  String get bodyPhotoDeleteTitle => 'Obrisati fotografiju?';

  @override
  String get bodyPhotoDeleteTooltip => 'Obriši fotografiju';

  @override
  String get bodyPhotoFromGallery => 'Izaberi iz galerije';

  @override
  String get bodyPhotoTake => 'Slikaj';

  @override
  String get bodyPhotoTooLarge => 'Ta fotografija je veća od 20 MB.';

  @override
  String get bodyPhotoWeightHelp =>
      'Ostavi prazno da se uzme najbliže merenje.';

  @override
  String get bodyPhotoWeightOptional => 'Težina (opciono)';

  @override
  String bodyPhotosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotografija',
      few: '$count fotografije',
      one: '$count fotografija',
    );
    return '$_temp0';
  }

  @override
  String get bodyPhotosEmptyMessage =>
      'Slikaj se spreda, sa strane i otpozadi na svakih nekoliko nedelja, pa uporedi bilo koje dve.';

  @override
  String get bodyPhotosEmptyTitle => 'Vidi koliko si napredovao';

  @override
  String get bodyPhotosPrivate => 'Samo ti ih vidiš.';

  @override
  String get bodyPhotosPrivateDetail =>
      'Fotografije napretka se nikad ne pojavljuju u objavama, a treneri ih ne vide.';

  @override
  String get bodyPhotosTab => 'Fotografije';

  @override
  String get bodyPoseAll => 'Sve';

  @override
  String get bodyPoseBack => 'Otpozadi';

  @override
  String get bodyPoseFront => 'Spreda';

  @override
  String get bodyPoseOther => 'Ostalo';

  @override
  String get bodyPoseSide => 'Sa strane';

  @override
  String get bodyRange1y => '1G';

  @override
  String bodyRatePerWeek(String rate) {
    return '$rate nedeljno';
  }

  @override
  String bodyTapeOutOfRange(
    String metric,
    String min,
    String max,
    String unit,
  ) {
    return '$metric mora biti između $min i $max $unit';
  }

  @override
  String get bodyTapeSection => 'Mere tela';

  @override
  String bodyTapeSectionHint(String unit) {
    return 'Opciono, u $unit';
  }

  @override
  String bodyTooltipTrend(String value) {
    return 'Trend $value';
  }

  @override
  String bodyTooltipWeighIn(String value) {
    return 'Merenje $value';
  }

  @override
  String get bodyTrendSeries => 'Trend težine';

  @override
  String get bodyTrendWeight => 'Trend težine';

  @override
  String get businessCheckInAllTime => 'Ukupno';

  @override
  String get businessCheckInAttendanceTitle => 'Dolasci';

  @override
  String get businessCheckInBusiestHours => 'Najposećeniji termini';

  @override
  String get businessCheckInByStaff => 'prijavilo osoblje';

  @override
  String get businessCheckInCameraDenied => 'Pristup kameri je isključen';

  @override
  String get businessCheckInCameraDeniedMessage =>
      'Dozvoli pristup kameri za Gym Bro u podešavanjima uređaja da bi skenirao kodove članova. Članove i dalje možeš da prijaviš po imenu.';

  @override
  String businessCheckInCameraStartFailed(String code) {
    return 'Kamera nije mogla da se pokrene ($code).';
  }

  @override
  String get businessCheckInCameraUnavailable => 'Kamera nije dostupna';

  @override
  String get businessCheckInCameraUnsupportedMessage =>
      'Ovaj uređaj ne može da skenira kodove. Prijavi članove po imenu.';

  @override
  String get businessCheckInCheckInAction => 'Prijavi';

  @override
  String get businessCheckInCheckIns => 'Prijave';

  @override
  String businessCheckInCheckedInAt(String time) {
    return 'Prijavljen u $time';
  }

  @override
  String get businessCheckInCheckingIn => 'Prijavljivanje…';

  @override
  String get businessCheckInClearSearch => 'Obriši pretragu';

  @override
  String businessCheckInCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijava',
      few: '$count prijave',
      one: '$count prijava',
    );
    return '$_temp0';
  }

  @override
  String businessCheckInDailyChartSemantics(
    int days,
    int total,
    String average,
  ) {
    return 'Grafikon prijava po danima, poslednjih $days dana: ukupno $total, prosečno $average dnevno.';
  }

  @override
  String get businessCheckInDismissHint => 'zatvori';

  @override
  String get businessCheckInGymFallback => 'Teretana';

  @override
  String businessCheckInHourlyChartSemantics(String hours) {
    return 'Grafikon prijava po satima. Najveća gužva: $hours.';
  }

  @override
  String businessCheckInLastDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Poslednjih $days dana',
      few: 'Poslednja $days dana',
      one: 'Poslednji $days dan',
    );
    return '$_temp0';
  }

  @override
  String businessCheckInLastVisit(String when) {
    return 'Poslednji dolazak: $when';
  }

  @override
  String get businessCheckInManual => 'Ručna prijava';

  @override
  String get businessCheckInManualShort => 'Ručno';

  @override
  String get businessCheckInMemberFallback => 'Član';

  @override
  String businessCheckInMembersInDays(int days) {
    return 'Članovi ($days d)';
  }

  @override
  String businessCheckInMembershipEnded(String type, String date) {
    return '$type · istekla $date';
  }

  @override
  String businessCheckInMembershipValidUntil(String type, String date) {
    return '$type · važi do $date';
  }

  @override
  String businessCheckInNewCodeIn(String time) {
    return 'Novi kod za $time';
  }

  @override
  String get businessCheckInNextDay => 'Sledeći dan';

  @override
  String get businessCheckInNoCheckInsInPeriod =>
      'Još nema prijava u ovom periodu.';

  @override
  String get businessCheckInNoGymMessage =>
      'Kada te teretana doda kao člana, ovde će se pojaviti tvoj kod za prijavu.';

  @override
  String get businessCheckInNoGymTitle => 'Nema teretane za prijavu';

  @override
  String get businessCheckInNoMatches => 'Nema članova koji odgovaraju';

  @override
  String get businessCheckInNoMatchesMessage => 'Probaj drugo ime ili e-mail.';

  @override
  String get businessCheckInNoMembers => 'Još nema članova';

  @override
  String get businessCheckInNoMembersMessage =>
      'Ovde se prikazuju članovi dodati u ovu teretanu.';

  @override
  String get businessCheckInNoMembershipOnFile => 'Nema evidentirane članarine';

  @override
  String get businessCheckInNoVisitsInPeriod => 'Nema dolazaka u ovom periodu.';

  @override
  String get businessCheckInNoVisitsMessage =>
      'Ovde će biti prikazane tvoje prijave.';

  @override
  String get businessCheckInNoVisitsTitle => 'Još nema dolazaka';

  @override
  String get businessCheckInNoneOnDay => 'Nema prijava tog dana';

  @override
  String get businessCheckInNoneToday => 'Danas još nema prijava';

  @override
  String get businessCheckInNotEnoughData => 'Još nema dovoljno podataka.';

  @override
  String get businessCheckInOpenScanner => 'Otvori skener';

  @override
  String businessCheckInPeak(String hours) {
    return 'Najveća gužva: $hours';
  }

  @override
  String get businessCheckInPickDayHelp => 'Prikaži prijave za';

  @override
  String get businessCheckInPointCamera => 'Usmeri kameru ka kodu člana';

  @override
  String get businessCheckInPreviousDay => 'Prethodni dan';

  @override
  String get businessCheckInQrNotConfigured =>
      'QR prijava još nije podešena na ovom serveru. Zamoli recepciju da te prijavi po imenu.';

  @override
  String get businessCheckInQrScan => 'QR skeniranje';

  @override
  String businessCheckInQrSemantics(String gym) {
    return 'QR kod za prijavu u teretanu $gym';
  }

  @override
  String get businessCheckInRecentVisits => 'Nedavni dolasci';

  @override
  String get businessCheckInRefreshCode => 'Osveži kod';

  @override
  String businessCheckInRefreshFailed(String error) {
    return 'Osvežavanje nije uspelo: $error';
  }

  @override
  String get businessCheckInRefreshingCode => 'Osvežavanje koda…';

  @override
  String get businessCheckInResultCheckedIn => 'Prijavljen';

  @override
  String get businessCheckInResultDuplicate => 'Već prijavljen';

  @override
  String get businessCheckInResultFailed => 'Prijava nije uspela';

  @override
  String get businessCheckInResultNoMembership => 'Nema aktivnu članarinu';

  @override
  String get businessCheckInScanHint => 'Skeniraj kod člana da ga prijaviš.';

  @override
  String get businessCheckInScanTitle => 'Skeniranje prijave';

  @override
  String get businessCheckInScanTooltip => 'Skeniraj prijave';

  @override
  String get businessCheckInSearchHint =>
      'Pretraži članove po imenu ili e-mailu';

  @override
  String businessCheckInSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijavljenih u ovoj sesiji',
      few: '$count prijavljena u ovoj sesiji',
      one: '$count prijavljen u ovoj sesiji',
    );
    return '$_temp0';
  }

  @override
  String get businessCheckInShowAtDesk => 'Pokaži ovaj kod na recepciji';

  @override
  String get businessCheckInShowMore => 'Prikaži još';

  @override
  String get businessCheckInStaffNotice =>
      'Ovde si osoblje, ne član. Ovaj kod služi za testiranje skenera.';

  @override
  String get businessCheckInThisWeek => 'Ove nedelje';

  @override
  String get businessCheckInTitle => 'Prijava u teretanu';

  @override
  String get businessCheckInTopMembers => 'Najredovniji članovi';

  @override
  String get businessCheckInTorchOff => 'Isključi blic';

  @override
  String get businessCheckInTorchOn => 'Uključi blic';

  @override
  String businessCheckInTotalPerDay(int count, String average) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijava',
      few: '$count prijave',
      one: '$count prijava',
    );
    return '$_temp0 · $average dnevno';
  }

  @override
  String get businessCheckInVisitsThisMonth => 'Dolasci ovog meseca';

  @override
  String businessCheckInVisitsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dolazaka',
      few: 'dolaska',
      one: 'dolazak',
    );
    return '$_temp0';
  }

  @override
  String get businessCheckInYesterday => 'Juče';

  @override
  String get businessGymAddExistingUser => 'Dodaj postojećeg korisnika';

  @override
  String get businessGymAddExistingUserHint =>
      'Pretraži korisnike koji su već u sistemu';

  @override
  String get businessGymAddMember => 'Dodaj člana';

  @override
  String get businessGymAlreadyMember => 'Već je član';

  @override
  String get businessGymAssign => 'Dodeli';

  @override
  String get businessGymAssignMembership => 'Dodeli članarinu';

  @override
  String get businessGymCancelMembership => 'Otkaži članarinu';

  @override
  String businessGymCancelMembershipMessage(String member, String type) {
    return 'Članarina „$type“ korisnika $member biće označena kao neaktivna. Istorija naplate se čuva.';
  }

  @override
  String get businessGymCancelMembershipTitle => 'Otkazati članarinu?';

  @override
  String businessGymDeleteMembershipMessage(String type) {
    return 'Ovim se trajno brišu članarina „$type“ i njene fakture. Da bi istorija ostala sačuvana, koristi Otkaži.';
  }

  @override
  String get businessGymDeleteMembershipTitle => 'Obrisati članarinu?';

  @override
  String get businessGymDetailAttendance => 'Dolasci';

  @override
  String get businessGymDetailInvoices => 'Fakture';

  @override
  String get businessGymDetailManage => 'Upravljaj';

  @override
  String get businessGymDetailManageMembers => 'Upravljaj članovima';

  @override
  String get businessGymDetailManageMembershipTypes =>
      'Upravljaj vrstama članarina';

  @override
  String get businessGymDetailMembers => 'Članovi';

  @override
  String businessGymDetailMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova',
      few: '$count člana',
      one: '$count član',
    );
    return '$_temp0';
  }

  @override
  String get businessGymDetailMembershipTypes => 'Vrste članarina';

  @override
  String get businessGymDetailMembershipTypesHint =>
      'Podesi cenovne planove na koje se članovi mogu upisati.';

  @override
  String businessGymDetailMore(int count) {
    return '+ još $count';
  }

  @override
  String get businessGymDetailPosts => 'Objave';

  @override
  String get businessGymDetailScanCheckIns => 'Skeniraj prijave';

  @override
  String get businessGymDetailSchedule => 'Raspored';

  @override
  String get businessGymDuration => 'Trajanje';

  @override
  String get businessGymEditMember => 'Izmeni člana';

  @override
  String get businessGymEmail => 'Imejl';

  @override
  String get businessGymExtend => 'Produži';

  @override
  String get businessGymExtendMembership => 'Produži članarinu';

  @override
  String businessGymExtendedUntil(String date) {
    return 'Produženo do $date';
  }

  @override
  String get businessGymFirstName => 'Ime';

  @override
  String get businessGymFormAddLogo => 'Dodaj logo';

  @override
  String get businessGymFormDelete => 'Obriši biznis';

  @override
  String businessGymFormDeleteTitle(String name) {
    return 'Obrisati $name?';
  }

  @override
  String businessGymFormDeleted(String name) {
    return 'Obrisano: $name';
  }

  @override
  String get businessGymFormFrom => 'Od';

  @override
  String get businessGymFormLocation => 'Lokacija';

  @override
  String get businessGymFormName => 'Naziv';

  @override
  String get businessGymFormSaveChanges => 'Sačuvaj izmene';

  @override
  String get businessGymFormSelectWorkingDay => 'Izaberi bar jedan radni dan';

  @override
  String get businessGymFormTitleEdit => 'Izmeni biznis';

  @override
  String get businessGymFormTo => 'Do';

  @override
  String get businessGymFormWorkingDays => 'Radni dani';

  @override
  String get businessGymFormWorkingHours => 'Radno vreme';

  @override
  String get businessGymGym => 'Teretana';

  @override
  String get businessGymInviteMemberTitle => 'Pozovi člana';

  @override
  String get businessGymInviteNewMember => 'Pozovi novog člana';

  @override
  String get businessGymInviteNewMemberHint => 'Pošalji link za poziv imejlom';

  @override
  String get businessGymInviteResent => 'Pozivnica je ponovo poslata';

  @override
  String get businessGymInviteResentSuccess =>
      'Pozivnica je uspešno ponovo poslata';

  @override
  String get businessGymKeep => 'Zadrži';

  @override
  String get businessGymLastName => 'Prezime';

  @override
  String get businessGymMemberActions => 'Radnje za člana';

  @override
  String businessGymMembersTitle(String gym) {
    return '$gym — Članovi';
  }

  @override
  String get businessGymMembershipActions => 'Radnje za članarinu';

  @override
  String get businessGymMembershipAssigned => 'Članarina je dodeljena';

  @override
  String get businessGymMembershipFallback => 'Članarina';

  @override
  String get businessGymMembershipType => 'Vrsta članarine';

  @override
  String get businessGymMembershipTypeNotFound =>
      'Vrsta članarine nije pronađena za ovu teretanu';

  @override
  String get businessGymMemberships => 'Članarine';

  @override
  String businessGymMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meseci',
      few: '$months meseca',
      one: '$months mesec',
    );
    return '$_temp0';
  }

  @override
  String get businessGymNoMembersYet => 'Još nema članova';

  @override
  String businessGymNoMembershipAt(String gym) {
    return 'Nema članarine u teretani $gym';
  }

  @override
  String get businessGymNoMembershipTypes =>
      'Ova teretana još nema vrste članarina — prvo dodaj jednu.';

  @override
  String businessGymPlusMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '+$months meseci',
      few: '+$months meseca',
      one: '+$months mesec',
    );
    return '$_temp0';
  }

  @override
  String get businessGymRemove => 'Ukloni';

  @override
  String get businessGymRemoveFromGym => 'Ukloni iz teretane';

  @override
  String businessGymRemoveFromGymMessage(String name, String gym) {
    return 'Korisnik $name biće uklonjen iz teretane $gym.';
  }

  @override
  String get businessGymRemoveMemberMessage =>
      'Član će biti uklonjen iz ove teretane.';

  @override
  String get businessGymRemoveMemberTitle => 'Ukloniti člana?';

  @override
  String get businessGymResendInvite => 'Ponovo pošalji pozivnicu';

  @override
  String get businessGymRoleMember => 'Član';

  @override
  String get businessGymSendInvite => 'Pošalji pozivnicu';

  @override
  String get businessGymStatusActive => 'Aktivna';

  @override
  String get businessGymStatusCancelled => 'Otkazana';

  @override
  String get businessGymStatusExpired => 'Istekla';

  @override
  String businessGymTypePerMonth(String name, String price) {
    return '$name ($price/mes.)';
  }

  @override
  String get businessGymUsername => 'Korisničko ime';

  @override
  String get businessGymViewProgress => 'Pogledaj napredak';

  @override
  String get businessInvoiceStatusPaid => 'Plaćeno';

  @override
  String get businessInvoiceStatusUnpaid => 'Neplaćeno';

  @override
  String get businessInvoiceStatusVoid => 'Poništeno';

  @override
  String get businessItemTypeEquipment => 'Oprema';

  @override
  String get businessItemTypeGiftCard => 'Poklon kartica';

  @override
  String get businessItemTypeSupplement => 'Suplement';

  @override
  String get businessMgmtActiveMembership => 'Aktivna članarina';

  @override
  String get businessMgmtActiveUntil => 'Aktivan do';

  @override
  String get businessMgmtAddItem => 'Dodaj artikal';

  @override
  String get businessMgmtAddProductPhoto => 'Dodaj fotografiju proizvoda';

  @override
  String get businessMgmtAddType => 'Dodaj vrstu';

  @override
  String get businessMgmtAll => 'Sve';

  @override
  String get businessMgmtAllGyms => 'Sve teretane';

  @override
  String get businessMgmtAutoRenewOn => 'Automatsko obnavljanje uključeno';

  @override
  String get businessMgmtAutoRenewTurnedOff =>
      'Automatsko obnavljanje je isključeno';

  @override
  String get businessMgmtBillingHistory => 'Istorija plaćanja';

  @override
  String get businessMgmtBuyMembership => 'Kupi članarinu';

  @override
  String get businessMgmtClearDate => 'Obriši datum';

  @override
  String businessMgmtDeleteItemMessage(String name) {
    return 'Ukloniti „$name“ iz ove prodavnice?';
  }

  @override
  String get businessMgmtDeleteItemTitle => 'Obrisati artikal?';

  @override
  String businessMgmtDeleteMembershipTypeMessage(String name) {
    return 'Vrsta „$name“ biće obrisana. Postojeće članarine koje je koriste ostaju sačuvane.';
  }

  @override
  String get businessMgmtDeleteMembershipTypeTitle =>
      'Obrisati vrstu članarine?';

  @override
  String businessMgmtDeleteNamed(String name) {
    return 'Obriši $name';
  }

  @override
  String get businessMgmtDescriptionOptional => 'Opis (opciono)';

  @override
  String get businessMgmtEditItem => 'Izmeni artikal';

  @override
  String get businessMgmtEditMembershipType => 'Izmeni vrstu članarine';

  @override
  String businessMgmtEditNamed(String name) {
    return 'Izmeni $name';
  }

  @override
  String get businessMgmtExtendOrBuy => 'Produži ili kupi članarinu';

  @override
  String get businessMgmtGym => 'Teretana';

  @override
  String businessMgmtGymInvoicesTitle(String gymName) {
    return '$gymName — fakture';
  }

  @override
  String get businessMgmtInStock => 'Na stanju';

  @override
  String get businessMgmtInvalidNumber => 'Unesi ispravan broj';

  @override
  String get businessMgmtInvoice => 'Faktura';

  @override
  String get businessMgmtInvoiceMarkedPaid => 'Faktura označena kao plaćena';

  @override
  String get businessMgmtInvoiceMarkedUnpaid =>
      'Faktura označena kao neplaćena';

  @override
  String get businessMgmtInvoiceMarkedVoid => 'Faktura označena kao poništena';

  @override
  String get businessMgmtInvoicePaidThanks => 'Faktura je plaćena. Hvala!';

  @override
  String get businessMgmtInvoices => 'Fakture';

  @override
  String businessMgmtIssuedOn(String date) {
    return 'Izdata $date';
  }

  @override
  String get businessMgmtItemActive => 'Aktivan';

  @override
  String get businessMgmtItemInactive => 'Neaktivan';

  @override
  String get businessMgmtItems => 'Artikli';

  @override
  String get businessMgmtMarkPaid => 'Označi kao plaćenu';

  @override
  String get businessMgmtMarkUnpaid => 'Označi kao neplaćenu';

  @override
  String get businessMgmtMarkVoid => 'Označi kao poništenu';

  @override
  String get businessMgmtMembership => 'Članarina';

  @override
  String get businessMgmtMembershipExpired => 'Članarina je istekla';

  @override
  String get businessMgmtMembershipHistory => 'Istorija članarina';

  @override
  String businessMgmtMembershipTypesTitle(String gymName) {
    return '$gymName · vrste članarine';
  }

  @override
  String get businessMgmtMonthlyCost => 'Mesečna cena';

  @override
  String get businessMgmtName => 'Naziv';

  @override
  String get businessMgmtNewItem => 'Novi artikal';

  @override
  String get businessMgmtNewMembershipType => 'Nova vrsta članarine';

  @override
  String get businessMgmtNoActiveMembership => 'Nemaš aktivnu članarinu';

  @override
  String get businessMgmtNoExpiry => 'Bez isteka';

  @override
  String get businessMgmtNoInvoicesYet => 'Još nema faktura';

  @override
  String get businessMgmtNoItemsYet => 'Još nema artikala';

  @override
  String get businessMgmtNoMembershipBuyHint =>
      'Kupi članarinu u aplikaciji ili zamoli svoju teretanu da ti je podesi.';

  @override
  String get businessMgmtNoMembershipDeskHint =>
      'Zamoli svoju teretanu da ti podesi članarinu. Plaćanje se vrši na recepciji.';

  @override
  String get businessMgmtNoMembershipTypesYet => 'Još nema vrsta članarine';

  @override
  String get businessMgmtNoPaidInvoices => 'Nema plaćenih faktura';

  @override
  String get businessMgmtNoUnpaidInvoices => 'Nema neplaćenih faktura';

  @override
  String get businessMgmtNoVoidInvoices => 'Nema poništenih faktura';

  @override
  String get businessMgmtOrders => 'Porudžbine';

  @override
  String get businessMgmtOrdersSubtitle =>
      'Porudžbine kupaca, plaćanja i preuzimanja';

  @override
  String get businessMgmtOutOfStock => 'Nema na stanju';

  @override
  String businessMgmtPayNow(String amount) {
    return 'Plati sada · $amount';
  }

  @override
  String get businessMgmtPaymentsAtDesk =>
      'Članarine i fakture se plaćaju na recepciji tvoje teretane.';

  @override
  String businessMgmtPerMonth(String price) {
    return '$price mesečno';
  }

  @override
  String businessMgmtPerMonthShort(String price) {
    return '$price/mes.';
  }

  @override
  String get businessMgmtPickDate => 'Izaberi datum';

  @override
  String get businessMgmtPosts => 'Objave';

  @override
  String get businessMgmtPrice => 'Cena';

  @override
  String businessMgmtQuantity(int quantity) {
    return 'Na stanju: $quantity';
  }

  @override
  String get businessMgmtRenewMembership => 'Obnovi članarinu';

  @override
  String get businessMgmtRenewsMonthly =>
      'Automatski se obnavlja svakog meseca';

  @override
  String get businessMgmtSaveChanges => 'Sačuvaj izmene';

  @override
  String get businessMgmtTurnOff => 'Isključi';

  @override
  String get businessMgmtTurnOffAutoRenew => 'Isključi automatsko obnavljanje';

  @override
  String businessMgmtTurnOffAutoRenewMessage(String date) {
    return 'Članarina ostaje aktivna do $date i više neće biti naplaćivana.';
  }

  @override
  String get businessMgmtTurnOffAutoRenewTitle =>
      'Isključiti automatsko obnavljanje?';

  @override
  String get businessMgmtType => 'Vrsta';

  @override
  String get businessMgmtTypeActive => 'Aktivna';

  @override
  String get businessMgmtTypeInactive => 'Neaktivna';

  @override
  String get businessMgmtUnknownMember => 'Nepoznat član';

  @override
  String businessMgmtUnpaidSummary(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neplaćenih faktura',
      few: '$count neplaćene fakture',
      one: '$count neplaćena faktura',
    );
    return '$_temp0 · za plaćanje $amount';
  }

  @override
  String get businessOrderStatusCancelled => 'Otkazano';

  @override
  String get businessOrderStatusFulfilled => 'Isporučeno';

  @override
  String get businessOrderStatusPaid => 'Plaćeno';

  @override
  String get businessOrderStatusPending => 'Na čekanju';

  @override
  String get businessPaymentMethodCard => 'Kartica';

  @override
  String get businessPaymentMethodPayAtPickup => 'Plaćanje pri preuzimanju';

  @override
  String get businessPaymentStatusCancelled => 'Otkazano';

  @override
  String get businessPaymentStatusFailed => 'Neuspešno';

  @override
  String get businessPaymentStatusPaid => 'Plaćeno';

  @override
  String get businessPaymentStatusPending => 'Na čekanju';

  @override
  String get businessPaymentStatusRefunded => 'Refundirano';

  @override
  String get businessQuantityDecrease => 'Smanji količinu';

  @override
  String get businessQuantityIncrease => 'Povećaj količinu';

  @override
  String businessQuantityValue(int value) {
    return 'Količina $value';
  }

  @override
  String businessShopAddWithPrice(String price) {
    return 'Dodaj · $price';
  }

  @override
  String businessShopAddedToCart(int quantity, String name) {
    return 'Dodato u korpu: $quantity × $name';
  }

  @override
  String get businessShopAllStockInCart =>
      'Sve dostupne zalihe su već u tvojoj korpi';

  @override
  String businessShopAutoRenewExplanation(String price) {
    return 'Sada ti se naplaćuje $price, a zatim svakog meseca. Automatsko obnavljanje možeš isključiti bilo kada na stranici članarine.';
  }

  @override
  String businessShopAvailableUntil(String date) {
    return 'Dostupno do $date';
  }

  @override
  String get businessShopAwaitingCardPayment => 'Čeka se plaćanje karticom';

  @override
  String get businessShopAwaitingYourCardPayment =>
      'Ova porudžbina čeka tvoje plaćanje karticom.';

  @override
  String get businessShopBrowseShops => 'Pregledaj prodavnice';

  @override
  String get businessShopBuyAtFrontDesk =>
      'Kupi ili produži članarinu na recepciji svoje teretane.';

  @override
  String get businessShopBuyMembershipTitle => 'Kupi članarinu';

  @override
  String businessShopBuyerPickedUp(String name) {
    return 'Porudžbina je preuzeta (kupac: $name).';
  }

  @override
  String get businessShopCancelOrder => 'Otkaži porudžbinu';

  @override
  String get businessShopCancelOrderTitle => 'Otkazati ovu porudžbinu?';

  @override
  String businessShopCardOfAmountWillBeRefunded(String total) {
    return 'Plaćanje karticom od $total biće refundirano.';
  }

  @override
  String get businessShopCardPaymentHint =>
      'Platićeš bezbedno preko Stripe-a, a zatim preuzeti porudžbinu.';

  @override
  String get businessShopCardUnavailableNow =>
      'Plaćanje karticom trenutno nije dostupno. Možeš platiti pri preuzimanju.';

  @override
  String get businessShopCardUnavailablePayAtPickup =>
      'Plaćanje karticom još nije dostupno. Platićeš kada preuzmeš porudžbinu.';

  @override
  String get businessShopCardWillBeRefunded =>
      'Plaćanje karticom biće refundirano.';

  @override
  String get businessShopCart => 'Korpa';

  @override
  String get businessShopCartEmpty => 'Korpa je prazna';

  @override
  String get businessShopCartEmptyHint => 'Dodirni artikal da ga dodaš.';

  @override
  String businessShopCartTotal(String price) {
    return 'Korpa · $price';
  }

  @override
  String get businessShopChooseDifferentGym => 'Izaberi drugu teretanu';

  @override
  String get businessShopClearSearch => 'Obriši pretragu';

  @override
  String businessShopConfirmBuyerPaid(String name, String total) {
    return 'Potvrdi uplatu od $total (kupac: $name).';
  }

  @override
  String businessShopConfirmCustomerPaid(String total) {
    return 'Potvrdi da je kupac platio $total.';
  }

  @override
  String businessShopConfirmPaidAtCounter(String total) {
    return 'Potvrdi da je kupac platio $total na kasi.';
  }

  @override
  String get businessShopConfirmingPayment => 'Potvrđujemo tvoje plaćanje…';

  @override
  String get businessShopCouldNotOpenPaymentPage =>
      'Nije moguće otvoriti stranicu za plaćanje';

  @override
  String get businessShopCustomer => 'Kupac';

  @override
  String get businessShopCustomerPickedUp => 'Kupac je preuzeo porudžbinu.';

  @override
  String get businessShopCustomerPickedUpOrder =>
      'Kupac je preuzeo porudžbinu.';

  @override
  String get businessShopDecreaseQuantity => 'Smanji količinu';

  @override
  String get businessShopEmptyCart => 'Isprazni korpu';

  @override
  String get businessShopFilterAll => 'Sve';

  @override
  String businessShopFromPricePerMonth(String price) {
    return 'Od $price mesečno';
  }

  @override
  String businessShopInCartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikala u korpi',
      few: '$count artikla u korpi',
      one: '$count artikal u korpi',
    );
    return '$_temp0';
  }

  @override
  String businessShopInStock(int count) {
    return 'Na stanju: $count';
  }

  @override
  String businessShopInYourCart(int count) {
    return 'U tvojoj korpi: $count';
  }

  @override
  String get businessShopIncreaseQuantity => 'Povećaj količinu';

  @override
  String businessShopItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
    );
    return '$_temp0';
  }

  @override
  String get businessShopItems => 'Artikli';

  @override
  String get businessShopItemsBackInStock => 'Artikli se vraćaju na stanje.';

  @override
  String businessShopLeftCount(int count) {
    return 'Još $count';
  }

  @override
  String get businessShopLength => 'Trajanje';

  @override
  String get businessShopMarkAsFulfilledTitle => 'Označiti kao isporučeno?';

  @override
  String get businessShopMarkAsPaidTitle => 'Označiti kao plaćeno?';

  @override
  String get businessShopMarkFulfilled => 'Označi kao isporučeno';

  @override
  String get businessShopMarkPaid => 'Označi kao plaćeno';

  @override
  String get businessShopMembershipPaymentSuccess =>
      'Plaćanje uspešno. Tvoja članarina je aktivna!';

  @override
  String get businessShopMembershipType => 'Vrsta članarine';

  @override
  String get businessShopMyOrders => 'Moje porudžbine';

  @override
  String get businessShopNewOrdersHint =>
      'Nove porudžbine kupaca pojaviće se ovde.';

  @override
  String get businessShopNoGymSellsMemberships =>
      'Nijedna teretana još ne prodaje članarine u aplikaciji.';

  @override
  String get businessShopNoGymsMatch => 'Nijedna teretana ne odgovara pretrazi';

  @override
  String get businessShopNoMembershipsForSale => 'Nema članarina u prodaji';

  @override
  String businessShopNoOrdersWithStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'pending': 'Nema porudžbina na čekanju',
      'paid': 'Nema plaćenih porudžbina',
      'fulfilled': 'Nema isporučenih porudžbina',
      'cancelled': 'Nema otkazanih porudžbina',
      'other': 'Nema porudžbina',
    });
    return '$_temp0';
  }

  @override
  String get businessShopNoOrdersYet => 'Još nema porudžbina';

  @override
  String get businessShopNoOrdersYetMessage =>
      'Artikli koje poručiš iz prodavnice pojaviće se ovde.';

  @override
  String get businessShopNoProductsMatch =>
      'Nijedan artikal ne odgovara pretrazi';

  @override
  String get businessShopNoProductsYet => 'Ova prodavnica još nema artikala';

  @override
  String get businessShopNoShopsYet => 'Još nema prodavnica';

  @override
  String get businessShopNoShopsYetMessage =>
      'Prodavnice će se pojaviti ovde kada se otvore.';

  @override
  String get businessShopNotYet => 'Još nije';

  @override
  String get businessShopNote => 'Napomena';

  @override
  String get businessShopNoteForShop => 'Napomena za prodavnicu (opciono)';

  @override
  String businessShopOneTimeExplanation(String price, String gym) {
    return 'Jednokratna uplata od $price. Ako već imaš članarinu u teretani $gym, biće produžena.';
  }

  @override
  String get businessShopOnlinePaymentsUnavailable =>
      'Onlajn plaćanje nije dostupno';

  @override
  String get businessShopOrder => 'Porudžbina';

  @override
  String businessShopOrderIdStatusChanged(String status, String id) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'paid': 'Porudžbina $id je označena kao plaćena.',
      'fulfilled': 'Porudžbina $id je označena kao isporučena.',
      'cancelled': 'Porudžbina $id je otkazana.',
      'other': 'Porudžbina $id je ažurirana.',
    });
    return '$_temp0';
  }

  @override
  String get businessShopOrderPaymentSuccess =>
      'Plaćanje uspešno. Tvoja porudžbina je plaćena!';

  @override
  String businessShopOrderStatusChanged(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'paid': 'Porudžbina je označena kao plaćena.',
      'fulfilled': 'Porudžbina je označena kao isporučena.',
      'cancelled': 'Porudžbina je otkazana.',
      'other': 'Porudžbina je ažurirana.',
    });
    return '$_temp0';
  }

  @override
  String businessShopOrderWithId(String id) {
    return 'Porudžbina $id';
  }

  @override
  String get businessShopOrders => 'Porudžbine';

  @override
  String get businessShopOutOfStock => 'Nema na stanju';

  @override
  String businessShopPayAmount(String price) {
    return 'Plati $price';
  }

  @override
  String get businessShopPayByCard => 'Plati karticom';

  @override
  String businessShopPayNow(String price) {
    return 'Plati sada · $price';
  }

  @override
  String get businessShopPayment => 'Plaćanje';

  @override
  String get businessShopPaymentCancelled => 'Plaćanje otkazano';

  @override
  String get businessShopPaymentFailed =>
      'Plaćanje nije uspelo. Novac ti nije naplaćen.';

  @override
  String get businessShopPaymentNotConfirmedYet =>
      'Plaćanje još nije potvrđeno. Obavestićemo te kada bude gotovo.';

  @override
  String get businessShopPaymentRefunded => 'Novac je refundiran';

  @override
  String get businessShopPaymentStillProcessing =>
      'Tvoje plaćanje se još obrađuje. Obavestićemo te kada bude potvrđeno.';

  @override
  String get businessShopPaymentSuccessful => 'Plaćanje uspešno';

  @override
  String get businessShopPickupPaymentHint =>
      'Plati u prodavnici kada preuzmeš porudžbinu.';

  @override
  String businessShopPlaceOrderAndPay(String price) {
    return 'Poruči i plati $price';
  }

  @override
  String businessShopPlaceOrderTotal(String price) {
    return 'Poruči · $price';
  }

  @override
  String get businessShopPlanMonthlyAutoRenew =>
      'Mesečno, automatsko obnavljanje';

  @override
  String businessShopPlanMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meseci',
      few: '$months meseca',
      one: '$months mesec',
    );
    return '$_temp0';
  }

  @override
  String businessShopPriceEachLineTotal(String price, String total) {
    return '$price po komadu · $total';
  }

  @override
  String businessShopPricePerMonth(String price) {
    return '$price mesečno';
  }

  @override
  String businessShopProductCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikala',
      few: '$count artikla',
      one: '$count artikal',
    );
    return '$_temp0';
  }

  @override
  String businessShopQuantityValue(int count) {
    return 'Količina: $count';
  }

  @override
  String get businessShopRefundDone => 'Plaćanje karticom je refundirano.';

  @override
  String get businessShopRefundFailed =>
      'Refundacija nije uspela. Refundiraj uplatu preko Stripe-a.';

  @override
  String get businessShopRefundManual => 'Refundiraj plaćanje karticom ručno.';

  @override
  String get businessShopRemove => 'Ukloni';

  @override
  String businessShopRemovedFromCart(String items) {
    return 'Uklonjeno iz korpe (više nije dostupno): $items';
  }

  @override
  String get businessShopSearchGyms => 'Pretraži teretane';

  @override
  String get businessShopSearchProducts => 'Pretraži artikle';

  @override
  String get businessShopShop => 'Prodavnica';

  @override
  String get businessShopSoldOut => 'Rasprodato';

  @override
  String get businessShopStatus => 'Status';

  @override
  String businessShopSubscribePerMonth(String price) {
    return 'Pretplati se · $price mesečno';
  }

  @override
  String get businessShopTimelinePlaced => 'Porudžbina kreirana';

  @override
  String get businessShopTotal => 'Ukupno';

  @override
  String get businessShopYourCart => 'Tvoja korpa';

  @override
  String get calendarCancelled => 'Otkazano';

  @override
  String calendarDayLabel(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
      zero: 'ništa zakazano',
    );
    return '$day, $_temp0';
  }

  @override
  String get calendarDone => 'Završeno';

  @override
  String get calendarGoToToday => 'Idi na danas';

  @override
  String calendarNextDay(String range) {
    return '$range (+1 dan)';
  }

  @override
  String get calendarNextWeek => 'Sledeća nedelja';

  @override
  String get calendarNothingOnDay => 'Ništa ovog dana';

  @override
  String calendarNow(String time) {
    return 'Sada, $time';
  }

  @override
  String get calendarPreviousWeek => 'Prethodna nedelja';

  @override
  String get challengeCancel => 'Otkaži';

  @override
  String get challengeCompleted => 'Završeno';

  @override
  String challengeCompletedOn(String date) {
    return 'Završeno $date';
  }

  @override
  String get challengeCreate => 'Novi izazov';

  @override
  String challengeCreatedBy(String name) {
    return 'Autor: $name';
  }

  @override
  String challengeDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count dana',
      few: 'Još $count dana',
      one: 'Još $count dan',
    );
    return '$_temp0';
  }

  @override
  String get challengeDelete => 'Obriši izazov';

  @override
  String challengeDeleteConfirm(String title) {
    return 'Obrisati „$title“? Briše se i napredak svih učesnika.';
  }

  @override
  String get challengeDeleted => 'Izazov je obrisan';

  @override
  String get challengeEdit => 'Izmeni izazov';

  @override
  String get challengeEnded => 'Završen';

  @override
  String challengeEndedOn(String date) {
    return 'Završen $date';
  }

  @override
  String get challengeFormCreate => 'Napravi izazov';

  @override
  String get challengeFormDates => 'Kada';

  @override
  String get challengeFormDescription => 'Opis (nije obavezno)';

  @override
  String get challengeFormEnds => 'Završava se';

  @override
  String get challengeFormEndsBeforeStart => 'Mora da se završi posle početka.';

  @override
  String get challengeFormEveryone => 'Svi na Gym Bro';

  @override
  String challengeFormLength(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      few: '$count dana',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String get challengeFormLocked =>
      'Kada izazov počne, ne mogu se menjati šta se računa i datum početka.';

  @override
  String challengeFormMembersOf(String gym) {
    return 'Članovi teretane $gym';
  }

  @override
  String get challengeFormMetric => 'Šta se računa';

  @override
  String challengeFormNotify(String gym) {
    return 'Članovi teretane $gym dobiće obaveštenje kada ga napraviš.';
  }

  @override
  String get challengeFormSave => 'Sačuvaj';

  @override
  String get challengeFormSaved => 'Izazov je sačuvan';

  @override
  String get challengeFormStarts => 'Počinje';

  @override
  String get challengeFormTarget => 'Cilj';

  @override
  String get challengeFormTargetInvalid => 'Unesi ceo broj veći od 0';

  @override
  String get challengeFormTitle => 'Naziv';

  @override
  String get challengeFormTitleHint => 'npr. 30 dana gvožđa';

  @override
  String get challengeFormTitleRequired => 'Daj mu naziv';

  @override
  String get challengeFormTooLong => 'Izazov traje najviše godinu dana.';

  @override
  String get challengeFormWho => 'Za koga je';

  @override
  String challengeGoal(String goal) {
    return 'Cilj: $goal';
  }

  @override
  String get challengeGoalReached => 'Cilj ostvaren!';

  @override
  String get challengeHowItCounts => 'Šta se računa';

  @override
  String challengeHubIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Učestvuješ u $count izazova',
      one: 'Učestvuješ u 1 izazovu',
    );
    return '$_temp0';
  }

  @override
  String get challengeHubNone => 'Pridruži se izazovu, osvoji medalje';

  @override
  String challengeHubOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count otvorenih za prijavu',
      one: '1 otvoren za prijavu',
      zero: 'Novi svakog meseca',
    );
    return '$_temp0';
  }

  @override
  String get challengeHubTitle => 'Izazovi';

  @override
  String get challengeJoin => 'Pridruži se';

  @override
  String get challengeJoinChallenge => 'Pridruži se izazovu';

  @override
  String get challengeJoined => 'Unutra si! Idemo 💪';

  @override
  String get challengeJustCompleted => 'Izazov završen! 🏅';

  @override
  String get challengeJustCompletedBody =>
      'Rasturio si. Medalja je sada na tvom profilu.';

  @override
  String get challengeLastDay => 'Poslednji dan';

  @override
  String get challengeLeaderboard => 'Rang lista';

  @override
  String get challengeLeaderboardEmpty =>
      'Na listi još nema nikoga. Pridruži se i preuzmi vođstvo.';

  @override
  String get challengeLeave => 'Napusti izazov';

  @override
  String challengeLeaveConfirm(String title) {
    return 'Napustiti „$title“? Možeš ponovo da se pridružiš dok traje.';
  }

  @override
  String challengeMedalsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medalja',
      few: '$count medalje',
      one: '$count medalja',
    );
    return '$_temp0';
  }

  @override
  String get challengeMedalsPrivate =>
      'Ovaj nalog je privatan. Zaprati ga da vidiš medalje.';

  @override
  String get challengeMedalsTitle => 'Medalje iz izazova';

  @override
  String get challengeMetricActiveDays => 'Aktivni dani';

  @override
  String get challengeMetricCheckIns => 'Dolasci';

  @override
  String get challengeMetricMinutes => 'Minuti';

  @override
  String get challengeMetricVolume => 'Podignuta težina';

  @override
  String get challengeMetricWorkouts => 'Treninzi';

  @override
  String challengeMonthlyActiveDaysDescription(String month, int count) {
    return 'Treniraj $count različitih dana u mesecu $month.';
  }

  @override
  String challengeMonthlyActiveDaysTitle(String month, int count) {
    return 'Aktivan $month: $count dana';
  }

  @override
  String challengeMonthlyWorkoutsDescription(String month, int count) {
    return 'Završi $count treninga u mesecu $month. Računa se svaki trening, u teretani ili kod kuće.';
  }

  @override
  String challengeMonthlyWorkoutsTitle(String month, int count) {
    return '$month grind: $count treninga';
  }

  @override
  String get challengeMuteDescription =>
      'Završeni izazovi, novi izazovi u tvojim teretanama i godišnji pregled.';

  @override
  String get challengeMuteLabel => 'Izazovi i Wrapped';

  @override
  String challengeParticipants(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoba',
      few: '$count osobe',
      one: '$count osoba',
      zero: 'Još niko',
    );
    return '$_temp0';
  }

  @override
  String get challengePlatform => 'Gym Bro';

  @override
  String get challengeRuleActiveDays =>
      'Svaki dan sa završenim treningom računa se jednom.';

  @override
  String challengeRuleCheckIns(String gym) {
    return 'Svaki dan kada se prijaviš u $gym računa se jednom.';
  }

  @override
  String get challengeRuleMinutes =>
      'Računaju se minuti završenih treninga, najviše 4 sata po treningu.';

  @override
  String get challengeRuleVolume =>
      'Računa se težina × ponavljanja svake upisane serije.';

  @override
  String get challengeRuleWindow =>
      'Računaju se treninzi od početka izazova, i oni pre nego što si se pridružio.';

  @override
  String get challengeRuleWorkouts =>
      'Računa se svaki završen trening sa bar jednom upisanom serijom. Upiši ga najkasnije do kraja sledećeg dana.';

  @override
  String challengeStartsIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Počinje za $count dana',
      few: 'Počinje za $count dana',
      one: 'Počinje za $count dan',
    );
    return '$_temp0';
  }

  @override
  String get challengeStartsTomorrow => 'Počinje sutra';

  @override
  String challengeToGo(String amount) {
    return 'Još $amount';
  }

  @override
  String challengeUnitActiveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'aktivnih dana',
      few: 'aktivna dana',
      one: 'aktivan dan',
    );
    return '$_temp0';
  }

  @override
  String challengeUnitCheckIns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dolazaka',
      few: 'dolaska',
      one: 'dolazak',
    );
    return '$_temp0';
  }

  @override
  String get challengeUnitMinutes => 'min';

  @override
  String challengeUnitWorkouts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'treninga',
      few: 'treninga',
      one: 'trening',
    );
    return '$_temp0';
  }

  @override
  String get challengeUpcoming => 'Uskoro';

  @override
  String challengeYourRank(int rank) {
    return 'Ti si #$rank';
  }

  @override
  String get challengesEmptyJoin =>
      'Trenutno nema otvorenih izazova. Novi počinju svakog meseca.';

  @override
  String get challengesEmptyMedals => 'Završi izazov i osvoji prvu medalju.';

  @override
  String get challengesEmptyMine =>
      'Još nisi ni u jednom izazovu. Izaberi jedan i kreni.';

  @override
  String get challengesLoadFailed => 'Nije moguće učitati izazove.';

  @override
  String get challengesRetry => 'Pokušaj ponovo';

  @override
  String get challengesTabJoin => 'Pridruži se';

  @override
  String get challengesTabMedals => 'Medalje';

  @override
  String get challengesTabMine => 'Moji';

  @override
  String get challengesTitle => 'Izazovi';

  @override
  String get chatAccept => 'Prihvati';

  @override
  String chatAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodaj $count osoba',
      few: 'Dodaj $count osobe',
      one: 'Dodaj 1 osobu',
    );
    return '$_temp0';
  }

  @override
  String get chatAddPeople => 'Dodaj ljude';

  @override
  String get chatAddPeopleTitle => 'Dodaj ljude';

  @override
  String get chatAlreadyMember => 'Već je u grupi';

  @override
  String get chatArchive => 'Arhiviraj';

  @override
  String get chatArchived => 'Arhivirano';

  @override
  String get chatArchivedSnack => 'Čet je arhiviran';

  @override
  String get chatArchivedTitle => 'Arhivirani četovi';

  @override
  String get chatAttach => 'Priloži';

  @override
  String get chatBlock => 'Blokiraj';

  @override
  String get chatBlockConfirmBody =>
      'Neće moći da vam pišu niti da pronađu vaš profil. Neće biti obavešteni da ste ih blokirali.';

  @override
  String chatBlockConfirmTitle(String name) {
    return 'Blokirati korisnika $name?';
  }

  @override
  String chatBlockedSnack(String name) {
    return 'Korisnik $name je blokiran';
  }

  @override
  String get chatCancel => 'Otkaži';

  @override
  String get chatClearChat => 'Očisti čet';

  @override
  String get chatClearChatConfirm =>
      'Obrisati istoriju ovog četa samo za vas? Ostali je i dalje vide.';

  @override
  String get chatCleared => 'Čet je očišćen';

  @override
  String get chatCopied => 'Kopirano';

  @override
  String get chatCopy => 'Kopiraj';

  @override
  String get chatCreateGroup => 'Napravi grupu';

  @override
  String get chatDeleteChat => 'Obriši čet';

  @override
  String get chatDeleteChatConfirm =>
      'Obrisati ovaj čet? Briše se samo kod vas — druga osoba ga i dalje vidi.';

  @override
  String get chatDeleteGroup => 'Obriši grupu';

  @override
  String chatDeleteGroupConfirm(String title) {
    return 'Obrisati „$title” za sve? Ovo se ne može opozvati.';
  }

  @override
  String get chatEditGroup => 'Izmeni grupu';

  @override
  String get chatEdited => 'Izmenjeno';

  @override
  String get chatEditingMessage => 'Izmena poruke';

  @override
  String get chatEmptyArchived => 'Nema arhiviranih četova';

  @override
  String get chatEmptyInbox => 'Još nema četova';

  @override
  String get chatEmptyInboxHint => 'Započnite razgovor sa ekipom iz teretane.';

  @override
  String get chatEmptyRequests => 'Nema zahteva za poruke';

  @override
  String get chatEmptyRequestsHint =>
      'Ovde stižu poruke od ljudi koji vam ne mogu pisati direktno.';

  @override
  String get chatFailed => 'Nije poslato · Dodirnite za ponovni pokušaj';

  @override
  String get chatFollowingSection => 'Pratite';

  @override
  String get chatForward => 'Prosledi';

  @override
  String get chatForwardTitle => 'Prosledi';

  @override
  String get chatForwarded => 'Prosleđeno';

  @override
  String get chatGroupDescription => 'Opis';

  @override
  String get chatGroupFallback => 'Grupni čet';

  @override
  String get chatGroupInfo => 'Podaci o grupi';

  @override
  String get chatGroupName => 'Naziv grupe';

  @override
  String get chatGroupNameHint => 'Dajte grupi naziv (opciono)';

  @override
  String get chatGroupRequestBanner => 'Dodati ste u ovu grupu';

  @override
  String get chatGroupRequestHint =>
      'Prihvatite da biste se pridružili razgovoru.';

  @override
  String get chatInboxTitle => 'Poruke';

  @override
  String get chatInvited => 'Pozvan/a';

  @override
  String get chatJumpToLatest => 'Na najnovije';

  @override
  String get chatLeaveGroup => 'Napusti grupu';

  @override
  String chatLeaveGroupConfirm(String title) {
    return 'Napustiti „$title”? Nećete više dobijati poruke iz ove grupe.';
  }

  @override
  String get chatMakeAdmin => 'Postavi za admina';

  @override
  String get chatMakeOwner => 'Postavi za vlasnika grupe';

  @override
  String chatMakeOwnerConfirm(String name) {
    return 'Postaviti korisnika $name za vlasnika grupe? Vi ostajete admin.';
  }

  @override
  String get chatMarkRead => 'Označi kao pročitano';

  @override
  String get chatMediaAudio => '🎤 Audio';

  @override
  String get chatMediaFile => '📎 Fajl';

  @override
  String get chatMediaPhoto => '📷 Fotografija';

  @override
  String get chatMediaVideo => '🎥 Video';

  @override
  String chatMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova',
      few: '$count člana',
      one: '1 član',
    );
    return '$_temp0';
  }

  @override
  String get chatMembersTitle => 'Članovi';

  @override
  String get chatMessageHint => 'Poruka…';

  @override
  String get chatMessageMember => 'Poruka';

  @override
  String get chatMessageUnsent => 'Poruka je povučena';

  @override
  String get chatMoreOptions => 'Još opcija';

  @override
  String get chatMute => 'Isključi obaveštenja';

  @override
  String get chatMutedSnack => 'Obaveštenja su isključena';

  @override
  String get chatNewMessage => 'Nova poruka';

  @override
  String get chatNoAudio => 'Još nema audio snimaka';

  @override
  String get chatNoFiles => 'Još nema fajlova';

  @override
  String get chatNoMedia => 'Još nema fotografija ni video snimaka';

  @override
  String get chatNoPeopleFound => 'Nema pronađenih osoba';

  @override
  String chatNoResults(String query) {
    return 'Nijedan čet ne odgovara pojmu „$query”';
  }

  @override
  String chatNoteRepliedPreview(String text) {
    return 'Odgovor na belešku: $text';
  }

  @override
  String get chatNoteRepliedTheirs => 'Odgovorio/la si na njihovu belešku';

  @override
  String get chatNoteRepliedYours => 'Odgovor na tvoju belešku';

  @override
  String get chatNotesAudienceCloseFriends => 'Bliski prijatelji';

  @override
  String get chatNotesAudienceLabel => 'Podeli sa';

  @override
  String get chatNotesAudienceMutuals => 'Pratioci koje i ti pratiš';

  @override
  String get chatNotesDelete => 'Obriši belešku';

  @override
  String get chatNotesDeleted => 'Beleška je obrisana';

  @override
  String get chatNotesEditorTitle => 'Tvoja beleška';

  @override
  String get chatNotesHint => 'Podeli misao…';

  @override
  String get chatNotesLeaveNote => 'Ostavi belešku';

  @override
  String chatNotesOf(String name) {
    return 'Beleška: $name';
  }

  @override
  String get chatNotesOpenChat => 'Otvori čet';

  @override
  String chatNotesReplyHint(String name) {
    return 'Odgovori korisniku $name…';
  }

  @override
  String get chatNotesReplySent => 'Odgovor je poslat';

  @override
  String get chatNotesShare => 'Podeli';

  @override
  String get chatNotesShared => 'Beleška je podeljena';

  @override
  String get chatNotesVisibleFor =>
      'Beleške se prikazuju iznad poruka 24 sata.';

  @override
  String get chatNotesYourNote => 'Tvoja beleška';

  @override
  String get chatOpenFile => 'Otvori fajl';

  @override
  String get chatOriginalNotFound => 'Originalna poruka nije pronađena';

  @override
  String get chatPause => 'Pauziraj';

  @override
  String chatPeopleAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodato je $count osoba',
      few: 'Dodate su $count osobe',
      one: 'Dodata je 1 osoba',
    );
    return '$_temp0';
  }

  @override
  String get chatPhotoMessage => 'Fotografija';

  @override
  String get chatPin => 'Zakači';

  @override
  String get chatPinLimit => 'Možeš zakačiti najviše 3 četa';

  @override
  String get chatPinned => 'Zakačeno';

  @override
  String get chatPinnedSnack => 'Čet je zakačen';

  @override
  String get chatPlay => 'Pusti';

  @override
  String chatPreviewSender(String name, String text) {
    return '$name: $text';
  }

  @override
  String chatPreviewYou(String text) {
    return 'Vi: $text';
  }

  @override
  String get chatReactions => 'Reakcije';

  @override
  String get chatRemoveAdmin => 'Ukloni kao admina';

  @override
  String get chatRemoveAttachment => 'Ukloni';

  @override
  String get chatRemoveMember => 'Ukloni iz grupe';

  @override
  String chatRemoveMemberConfirm(String name) {
    return 'Ukloniti korisnika $name iz grupe?';
  }

  @override
  String get chatRemoveMessage => 'Ukloni za sve';

  @override
  String get chatReply => 'Odgovori';

  @override
  String chatReplyingTo(String name) {
    return 'Odgovor za $name';
  }

  @override
  String get chatReplyingToYourself => 'Odgovor na sopstvenu poruku';

  @override
  String get chatReport => 'Prijavi';

  @override
  String get chatReportHarassment => 'Uznemiravanje ili maltretiranje';

  @override
  String get chatReportImpersonation => 'Lažno predstavljanje';

  @override
  String get chatReportInappropriate => 'Neprikladan sadržaj';

  @override
  String get chatReportOther => 'Nešto drugo';

  @override
  String get chatReportSent => 'Hvala — pregledaćemo prijavu.';

  @override
  String get chatReportSpam => 'Spam';

  @override
  String get chatReportTitle => 'Zašto prijavljujete?';

  @override
  String chatRequestBanner(String name) {
    return '$name želi da vam piše';
  }

  @override
  String get chatRequestBannerHint =>
      'Neće znati da ste videli poruku dok ne prihvatite.';

  @override
  String get chatRoleAdmin => 'Admin';

  @override
  String get chatRoleOwner => 'Vlasnik';

  @override
  String get chatSaveEdit => 'Sačuvaj';

  @override
  String chatSayHi(String name) {
    return 'Pozdravite osobu $name 👋';
  }

  @override
  String get chatSayHiGroup => 'Pozdravite grupu 👋';

  @override
  String get chatSearchHint => 'Pretraga';

  @override
  String get chatSearchPeople => 'Pretraži ljude';

  @override
  String get chatSeen => 'Viđeno';

  @override
  String get chatSelected => 'Izabrano';

  @override
  String get chatSend => 'Pošalji';

  @override
  String get chatSending => 'Šalje se…';

  @override
  String get chatSent => 'Poslato';

  @override
  String get chatSharedMedia => 'Mediji, fajlovi i audio';

  @override
  String get chatSomeone => 'Neko';

  @override
  String get chatStartChat => 'Ćaskaj';

  @override
  String get chatSuggestedSection => 'Predlozi';

  @override
  String chatSysAdded(String who, String name, String targets) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Dodali ste: $targets',
      'other': '$name je dodao/la: $targets',
    });
    return '$_temp0';
  }

  @override
  String chatSysCreated(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Napravili ste grupu',
      'other': '$name je napravio/la grupu',
    });
    return '$_temp0';
  }

  @override
  String chatSysLeft(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Napustili ste grupu',
      'other': '$name je napustio/la grupu',
    });
    return '$_temp0';
  }

  @override
  String chatSysMadeAdmin(String who, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Postavili ste za admina: $target',
      'other': '$name je postavio/la za admina: $target',
    });
    return '$_temp0';
  }

  @override
  String chatSysMadeOwner(String who, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Postavili ste za vlasnika grupe: $target',
      'other': '$name je postavio/la za vlasnika grupe: $target',
    });
    return '$_temp0';
  }

  @override
  String chatSysNameCleared(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Uklonili ste naziv grupe',
      'other': '$name je uklonio/la naziv grupe',
    });
    return '$_temp0';
  }

  @override
  String chatSysPhoto(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Promenili ste fotografiju grupe',
      'other': '$name je promenio/la fotografiju grupe',
    });
    return '$_temp0';
  }

  @override
  String chatSysRemoved(String who, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Uklonili ste: $target',
      'other': '$name je uklonio/la: $target',
    });
    return '$_temp0';
  }

  @override
  String chatSysRemovedAdmin(String who, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Uklonili ste kao admina: $target',
      'other': '$name je uklonio/la kao admina: $target',
    });
    return '$_temp0';
  }

  @override
  String chatSysRenamed(String who, String name, String title) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Nazvali ste grupu „$title”',
      'other': '$name je nazvao/la grupu „$title”',
    });
    return '$_temp0';
  }

  @override
  String chatSysUpdated(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Ažurirali ste grupu',
      'other': '$name je ažurirao/la grupu',
    });
    return '$_temp0';
  }

  @override
  String get chatTabAudio => 'Audio';

  @override
  String get chatTabChats => 'Četovi';

  @override
  String get chatTabFiles => 'Fajlovi';

  @override
  String get chatTabMedia => 'Mediji';

  @override
  String get chatTabRequests => 'Zahtevi';

  @override
  String get chatTapToRemove => 'Dodirnite za uklanjanje';

  @override
  String get chatTo => 'Za:';

  @override
  String get chatUnarchive => 'Vrati iz arhive';

  @override
  String get chatUnarchivedSnack => 'Čet je vraćen u prijemno sanduče';

  @override
  String get chatUndo => 'Opozovi';

  @override
  String get chatUnmute => 'Uključi obaveštenja';

  @override
  String get chatUnmutedSnack => 'Obaveštenja su uključena';

  @override
  String get chatUnpin => 'Otkači';

  @override
  String get chatUnpinnedSnack => 'Čet je otkačen';

  @override
  String chatUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nepročitanih poruka',
      few: '$count nepročitane poruke',
      one: '1 nepročitana poruka',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsend => 'Povuci poruku';

  @override
  String get chatUnsendConfirmBody => 'Biće uklonjena za sve u ovom četu.';

  @override
  String get chatUnsendConfirmTitle => 'Povući poruku?';

  @override
  String get chatVideoMessage => 'Video';

  @override
  String get chatViewProfile => 'Pogledaj profil';

  @override
  String get chatVoiceCancel => 'Odbaci snimak';

  @override
  String get chatVoiceFailed => 'Snimanje zvuka nije uspelo';

  @override
  String get chatVoiceMessage => 'Glasovna poruka';

  @override
  String get chatVoicePermission =>
      'Dozvoli pristup mikrofonu da bi snimao/la glasovne poruke.';

  @override
  String get chatVoicePreview => '🎤 Glasovna poruka';

  @override
  String get chatVoiceRecord => 'Snimi glasovnu poruku';

  @override
  String get chatVoiceRecording => 'Snimanje';

  @override
  String get chatVoiceSend => 'Pošalji glasovnu poruku';

  @override
  String get chatVoiceTooShort => 'Snimak je prekratak';

  @override
  String get chatYesterday => 'Juče';

  @override
  String get chatYou => 'Vi';

  @override
  String get chatYouObject => 'vas';

  @override
  String get classCalendarAccept => 'Prihvati';

  @override
  String classCalendarBookedOf(int booked, int capacity) {
    return 'Rezervisano $booked od $capacity';
  }

  @override
  String classCalendarDayLabel(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count časova',
      few: '$count časa',
      one: '$count čas',
      zero: 'nema časova',
    );
    return '$day, $_temp0';
  }

  @override
  String get classCalendarDecline => 'Odbij';

  @override
  String get classCalendarInviteDeclined => 'Poziv odbijen';

  @override
  String classCalendarInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poziva',
      few: '$count poziva',
      one: '$count poziv',
    );
    return '$_temp0';
  }

  @override
  String classCalendarJoined(String title) {
    return 'Upisan/a si: $title. Termini su u tvom rasporedu.';
  }

  @override
  String get classCalendarNothingOnDay => 'Nema časova ovog dana';

  @override
  String get classCalendarOnlyMine => 'Samo moji';

  @override
  String classCalendarTrainerAccepted(String name) {
    return '$name je sada tvoj trener';
  }

  @override
  String classCalendarTrainerInvite(String name) {
    return '$name želi da te trenira';
  }

  @override
  String get classCalendarTrainerInviteHint =>
      'Prihvati da bi mogao/la da ti planira časove i treninge.';

  @override
  String classCalendarWaitlistShort(int count) {
    return '+$count čeka';
  }

  @override
  String get classSeriesActive => 'Aktivan';

  @override
  String get classSeriesActiveHint => 'Novi termini se stalno dodaju.';

  @override
  String get classSeriesAddTime => 'Dodaj vreme';

  @override
  String get classSeriesCancelInvite => 'Otkaži poziv';

  @override
  String get classSeriesCancelInviteMessage => 'Više neće moći da ga prihvate.';

  @override
  String classSeriesCancelInviteTitle(String name) {
    return 'Otkazati poziv za: $name?';
  }

  @override
  String get classSeriesCapacity => 'Mesta po terminu';

  @override
  String get classSeriesCapacityInvalid => 'Između 1 i 1000';

  @override
  String get classSeriesClearEndDate => 'Ukloni datum završetka';

  @override
  String get classSeriesCreate => 'Napravi čas';

  @override
  String get classSeriesCreateOne => 'Napravi čas';

  @override
  String get classSeriesCreated => 'Čas je napravljen';

  @override
  String get classSeriesDate => 'Datum';

  @override
  String get classSeriesDescription => 'Opis (opciono)';

  @override
  String classSeriesDoneCount(int count) {
    return 'Održano: $count';
  }

  @override
  String get classSeriesDuration => 'Trajanje (minuti)';

  @override
  String get classSeriesDurationInvalid => 'Između 5 i 1440 minuta';

  @override
  String get classSeriesEdit => 'Izmeni čas';

  @override
  String get classSeriesEmptyMessage =>
      'Napravi čas sa rasporedom. Njegovi termini se pojavljuju u tvom kalendaru 90 dana unapred.';

  @override
  String get classSeriesEmptyTitle => 'Još nema časova';

  @override
  String get classSeriesEndBeforeStart =>
      'Datum završetka ne može biti pre početka';

  @override
  String get classSeriesEnds => 'Završava se';

  @override
  String get classSeriesEveryDay => 'Svaki dan';

  @override
  String get classSeriesGym => 'Teretana';

  @override
  String classSeriesInClass(int count) {
    return 'U času: $count';
  }

  @override
  String get classSeriesInvite => 'Pozovi';

  @override
  String get classSeriesInviteAgain => 'Pozovi ponovo';

  @override
  String get classSeriesInviteHint =>
      'Kad prihvate poziv, svi termini im se pojavljuju u rasporedu.';

  @override
  String classSeriesInviteSent(String name) {
    return 'Poziv je poslat: $name';
  }

  @override
  String classSeriesInviteTitle(String title) {
    return 'Poziv na čas $title';
  }

  @override
  String classSeriesInvitedCount(int count) {
    return 'Pozvano: $count';
  }

  @override
  String get classSeriesLocation => 'Mesto (opciono)';

  @override
  String get classSeriesLocationHint => 'npr. Sala A';

  @override
  String get classSeriesMore => 'Još';

  @override
  String classSeriesNameYou(String name) {
    return '$name (ti)';
  }

  @override
  String get classSeriesNew => 'Novi čas';

  @override
  String classSeriesNext(String when) {
    return 'Sledeći: $when';
  }

  @override
  String get classSeriesNoEndDate => 'Bez datuma završetka';

  @override
  String get classSeriesNoEndDateHint =>
      'Traje dok ga ne zaustaviš. Termini se pojavljuju 90 dana unapred.';

  @override
  String get classSeriesNoGyms => 'Nema teretana u kojima treniraš';

  @override
  String get classSeriesNoGymsMessage =>
      'Kada te teretana doda kao trenera, moći ćeš tamo da praviš časove.';

  @override
  String get classSeriesNoPeople =>
      'Još nikoga. Pozovi svoje klijente, pratioce ili članove teretane.';

  @override
  String get classSeriesNoSessionsSoon => 'Nema termina u naredne dve nedelje.';

  @override
  String get classSeriesNoTrainer => 'Bez trenera';

  @override
  String get classSeriesNoUpcoming => 'Nema predstojećih termina';

  @override
  String classSeriesOnceOn(String date) {
    return 'Jednom, $date';
  }

  @override
  String get classSeriesOpenTimetable => 'Raspored časa';

  @override
  String get classSeriesOpenTimetableHint => 'Svi termini, osobe i pozivi';

  @override
  String get classSeriesPause => 'Pauziraj';

  @override
  String get classSeriesPauseMessage =>
      'Predstojeći termini se otkazuju, a prijavljene osobe dobijaju obaveštenje. Kad ga ponovo pokreneš, termini se vraćaju.';

  @override
  String get classSeriesPauseTitle => 'Pauzirati ovaj čas?';

  @override
  String get classSeriesPausedDone => 'Čas je pauziran';

  @override
  String get classSeriesPausedHint => 'Dok je pauziran, nema termina.';

  @override
  String get classSeriesPeople => 'Osobe';

  @override
  String get classSeriesPickWeekday => 'Izaberi bar jedan dan';

  @override
  String get classSeriesRemove => 'Ukloni sa časa';

  @override
  String get classSeriesRemoveMessage =>
      'Njihovi predstojeći termini ovog časa se otkazuju.';

  @override
  String classSeriesRemoveTime(String time) {
    return 'Ukloni $time';
  }

  @override
  String classSeriesRemoveTitle(String name) {
    return 'Ukloniti: $name?';
  }

  @override
  String classSeriesRemoved(String name) {
    return 'Uklonjeno: $name';
  }

  @override
  String get classSeriesRepeat => 'Ponavljanje';

  @override
  String get classSeriesRepeatDaily => 'Dnevno';

  @override
  String get classSeriesRepeatOnce => 'Jednom';

  @override
  String get classSeriesRepeatWeekly => 'Nedeljno';

  @override
  String get classSeriesResumedDone => 'Čas je ponovo aktivan';

  @override
  String get classSeriesSave => 'Sačuvaj';

  @override
  String get classSeriesSaved => 'Čas je izmenjen';

  @override
  String get classSeriesSetEndDate => 'Postavi datum završetka';

  @override
  String classSeriesSpots(int count) {
    return 'Mesta po terminu: $count';
  }

  @override
  String get classSeriesStarts => 'Počinje';

  @override
  String get classSeriesStateActive => 'Aktivan';

  @override
  String get classSeriesStateEnded => 'Završen';

  @override
  String get classSeriesStatePaused => 'Pauziran';

  @override
  String get classSeriesStatusAccepted => 'U času';

  @override
  String get classSeriesStatusDeclined => 'Odbio/la';

  @override
  String get classSeriesStatusPending => 'Pozvan/a';

  @override
  String get classSeriesTimes => 'Vremena početka';

  @override
  String get classSeriesTimesHint =>
      'Dodaj svako vreme kada se čas održava tokom dana.';

  @override
  String get classSeriesTimesMax => 'Najviše 12 vremena početka dnevno';

  @override
  String get classSeriesTimesRequired => 'Dodaj bar jedno vreme početka';

  @override
  String get classSeriesTimetable => 'Raspored';

  @override
  String get classSeriesTimetableChangeConfirm => 'Promeni';

  @override
  String get classSeriesTimetableChangeMessage =>
      'Predstojeći termini koji se više ne uklapaju se otkazuju, a prijavljene osobe dobijaju obaveštenje. Novi termini se dodaju svima u času.';

  @override
  String get classSeriesTimetableChangeTitle => 'Promeniti raspored?';

  @override
  String classSeriesTimezone(String zone) {
    return 'Vremena su po zoni $zone';
  }

  @override
  String get classSeriesTitle => 'Naziv';

  @override
  String get classSeriesTitleHint => 'npr. Jutarnji HIIT';

  @override
  String get classSeriesTitleRequired => 'Daj času naziv';

  @override
  String get classSeriesTrainer => 'Trener';

  @override
  String classSeriesUpcomingCount(int count) {
    return 'Predstoji: $count';
  }

  @override
  String get classSeriesUpcomingSessions => 'Predstojeći termini';

  @override
  String get classSeriesWeekdays => 'Ovim danima';

  @override
  String get classSeriesYou => 'Ti';

  @override
  String get closeFriendsPageAdd => 'Dodaj u bliske prijatelje';

  @override
  String get closeFriendsPageEmpty =>
      'Još nikog nema. Dodirni zvezdicu pored pratioca da ga dodaš.';

  @override
  String get closeFriendsPageFollowers => 'Tvoji pratioci';

  @override
  String get closeFriendsPageInfo =>
      'Samo ti vidiš svoju listu bliskih prijatelja — niko ne dobija obaveštenje kada ga dodaš ili ukloniš. Priče koje podeliš bliskim prijateljima vide samo oni, sa zelenim prstenom.';

  @override
  String closeFriendsPageListTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tvoja lista · $count osoba',
      few: 'Tvoja lista · $count osobe',
      one: 'Tvoja lista · 1 osoba',
      zero: 'Tvoja lista',
    );
    return '$_temp0';
  }

  @override
  String get closeFriendsPageNoFollowers =>
      'Još nemaš pratioce koje možeš da dodaš.';

  @override
  String get closeFriendsPageNoMatch =>
      'Nijedan pratilac ne odgovara pretrazi.';

  @override
  String get closeFriendsPageRemove => 'Ukloni iz bliskih prijatelja';

  @override
  String get closeFriendsPageSearchHint => 'Pretraži pratioce';

  @override
  String get closeFriendsPageTitle => 'Bliski prijatelji';

  @override
  String get commonBack => 'Nazad';

  @override
  String get commonCancel => 'Otkaži';

  @override
  String get commonClose => 'Zatvori';

  @override
  String get commonConfirm => 'Potvrdi';

  @override
  String get commonDelete => 'Obriši';

  @override
  String get commonEdit => 'Izmeni';

  @override
  String get commonLoading => 'Učitavanje…';

  @override
  String get commonNo => 'Ne';

  @override
  String get commonOk => 'U redu';

  @override
  String get commonRequired => 'Obavezno polje';

  @override
  String get commonRetry => 'Pokušaj ponovo';

  @override
  String get commonSave => 'Sačuvaj';

  @override
  String get commonSearch => 'Pretraga';

  @override
  String get commonSomethingWentWrong => 'Nešto nije u redu';

  @override
  String get commonToday => 'Danas';

  @override
  String get commonYes => 'Da';

  @override
  String get customersAdd => 'Dodaj klijenta';

  @override
  String get customersAddPickerHint =>
      'Tvoji pratioci, članovi teretana u kojima treniraš i osobe koje si ranije pozvao/la.';

  @override
  String get customersAddPickerTitle => 'Dodaj klijenta';

  @override
  String customersAdded(String name) {
    return '$name je pozvan/a da ti bude klijent';
  }

  @override
  String get customersCancelInvite => 'Otkaži poziv';

  @override
  String get customersChooseClassesHint =>
      'Nije obavezno. Svaki poziv na čas prihvataju sami, a ovo možeš kasnije da promeniš.';

  @override
  String customersChooseClassesTitle(String name) {
    return 'Pozovi $name na časove?';
  }

  @override
  String get customersClassDeclined => 'Odbio/la';

  @override
  String get customersClassIn => 'Na času';

  @override
  String get customersClassInvited => 'Pozvan/a';

  @override
  String get customersClassPaused => 'Pauziran';

  @override
  String get customersEmptyMessage =>
      'Dodaj svoje pratioce ili članove teretana u kojima treniraš. Svako koga pozoveš na čas pojaviće se i ovde.';

  @override
  String get customersEmptyTitle => 'Još nema klijenata';

  @override
  String get customersInvite => 'Pozovi';

  @override
  String get customersInviteCancelled => 'Poziv je otkazan';

  @override
  String customersInviteToClasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pozovi na $count časova',
      few: 'Pozovi na $count časa',
      one: 'Pozovi na 1 čas',
      zero: 'Pozovi na časove',
    );
    return '$_temp0';
  }

  @override
  String get customersInvited => 'Poziv je poslat';

  @override
  String get customersJustAdd => 'Samo dodaj';

  @override
  String get customersLogPastSession => 'Unesi prošli trening';

  @override
  String get customersNoActiveClasses =>
      'Još nemaš aktivnih časova na koje možeš da ih pozoveš.';

  @override
  String get customersNoClasses =>
      'Još ne vodiš nijedan čas. Napravi ga na kartici Časovi.';

  @override
  String get customersNoMatches => 'Nijedan klijent ne odgovara pretrazi';

  @override
  String get customersNotFound => 'Ova osoba više nije tvoj klijent.';

  @override
  String get customersNotInClass => 'Nije na ovom času';

  @override
  String get customersProgress => 'Napredak';

  @override
  String get customersProgressLocked => 'Dostupno kada prihvate tvoj poziv';

  @override
  String get customersProgressSubtitle => 'Treninzi, dizanja i mere tela';

  @override
  String get customersRemove => 'Ukloni';

  @override
  String get customersRemoveCustomer => 'Ukloni klijenta';

  @override
  String get customersRemoveCustomerMessage =>
      'Biće uklonjen/a i sa tvojih časova, a predstojeći termini se otkazuju. Više nećeš moći da vidiš njihov napredak.';

  @override
  String customersRemoveCustomerTitle(String name) {
    return 'Ukloniti $name?';
  }

  @override
  String get customersRemoveFromClass => 'Ukloni sa časa';

  @override
  String get customersRemoveFromClassMessage =>
      'Njihovi predstojeći termini ovog časa se otkazuju i dobijaju obaveštenje o tome.';

  @override
  String customersRemoveFromClassTitle(String title) {
    return 'Ukloniti sa časa $title?';
  }

  @override
  String get customersRemoved => 'Klijent je uklonjen';

  @override
  String get customersRemovedFromClass => 'Uklonjen/a sa časa';

  @override
  String get customersSearch => 'Pretraži klijente';

  @override
  String customersSessionWith(String name) {
    return 'Sa: $name';
  }

  @override
  String get customersStartSession => 'Započni trening';

  @override
  String get customersStartSessionSubtitle =>
      'Prati ga uživo; čuva se u njihovim treninzima sa tobom kao trenerom';

  @override
  String get customersStatusAccepted => 'Klijent';

  @override
  String get customersStatusPending => 'Poziv na čekanju';

  @override
  String get customersViewProfile => 'Pogledaj profil';

  @override
  String get customersYourClasses => 'Tvoji časovi';

  @override
  String get draftBadge => 'Nacrt';

  @override
  String get draftChooseSubtitle => 'Nastavi nacrt ili počni ispočetka.';

  @override
  String get draftChooseTitle => 'Tvoji nacrti';

  @override
  String get draftDelete => 'Obriši nacrt';

  @override
  String get draftDeleteTitle => 'Obrisati ovaj nacrt?';

  @override
  String get draftDeleted => 'Nacrt je obrisan';

  @override
  String get draftDiscard => 'Odbaci';

  @override
  String get draftDiscardChanges => 'Odbaci izmene';

  @override
  String draftEdited(String when) {
    return 'Izmenjeno $when';
  }

  @override
  String get draftEditingBanner =>
      'Uređuješ nacrt. Kada ga objaviš, nacrt se briše.';

  @override
  String get draftKeepEditing => 'Nastavi uređivanje';

  @override
  String draftMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotografija i videa',
      few: '$count fotografije i videa',
      one: '1 fotografija ili video',
    );
    return '$_temp0';
  }

  @override
  String draftOpenFailed(String error) {
    return 'Nacrt nije otvoren: $error';
  }

  @override
  String get draftOpening => 'Otvaranje nacrta…';

  @override
  String get draftSave => 'Sačuvaj nacrt';

  @override
  String get draftSaveBody =>
      'Nastavi kasnije tamo gde si stao. Nacrti su privatni — samo ih ti vidiš.';

  @override
  String get draftSaveChanges => 'Sačuvaj izmene';

  @override
  String draftSaveFailed(String error) {
    return 'Nacrt nije sačuvan: $error';
  }

  @override
  String get draftSaveTitle => 'Sačuvati kao nacrt?';

  @override
  String get draftSaved => 'Nacrt je sačuvan';

  @override
  String get draftSaving => 'Čuvanje nacrta…';

  @override
  String get draftStartNew => 'Počni novo';

  @override
  String get draftUntitled => 'Nacrt bez naslova';

  @override
  String get draftUpdateTitle => 'Sačuvati izmene nacrta?';

  @override
  String get feedAddMedia => 'Dodaj fotografije ili video';

  @override
  String get feedAddMore => 'Dodaj';

  @override
  String get feedAllComments => 'Nazad na sve komentare';

  @override
  String get feedCancelReply => 'Otkaži odgovor';

  @override
  String get feedCaptionHint => 'Napiši opis…';

  @override
  String get feedCollapseThread => 'Skupi nit';

  @override
  String get feedCommentsHeader => 'Komentari';

  @override
  String get feedComposerHint => 'Podeli fotografiju ili novost…';

  @override
  String get feedContinueThread => 'Nastavi ovu nit →';

  @override
  String get feedCopied => 'Kopirano';

  @override
  String get feedCopyText => 'Kopiraj tekst';

  @override
  String get feedDeletedComment => '[obrisano]';

  @override
  String get feedDiscard => 'Odbaci';

  @override
  String get feedDiscardTitle => 'Odbaciti ovu objavu?';

  @override
  String get feedDoubleTapToLove => 'Dodirni dvaput za srce';

  @override
  String get feedEmptyExploreBody => 'Popularne javne objave pojaviće se ovde.';

  @override
  String get feedEmptyExploreTitle => 'Još nema ničega za istraživanje';

  @override
  String get feedEmptyHomeBody =>
      'Zaprati ljude ili se učlani u teretanu da bi ovde video njihove objave.';

  @override
  String get feedEmptyHomeTitle => 'Tvoj feed je prazan';

  @override
  String get feedEndOfFeed => 'Video si sve';

  @override
  String get feedExpandThread => 'Proširi nit';

  @override
  String get feedExploreAction => 'Istraži popularne objave';

  @override
  String get feedHiddenComment => '[sakriveno]';

  @override
  String get feedLoadMoreComments => 'Učitaj još komentara';

  @override
  String feedMediaIndex(int index, int count) {
    return '$index/$count';
  }

  @override
  String feedMediaLimit(int count) {
    return 'Najviše $count fotografija ili video snimaka po objavi';
  }

  @override
  String get feedMore => 'još';

  @override
  String get feedMoveLeft => 'Pomeri levo';

  @override
  String get feedMoveRight => 'Pomeri desno';

  @override
  String get feedMultipleMedia => 'Više fotografija ili video snimaka';

  @override
  String get feedNewPost => 'Nova objava';

  @override
  String get feedNoReactions => 'Još nema reakcija';

  @override
  String get feedOp => 'AUTOR';

  @override
  String feedOpenProfile(String name) {
    return 'Otvori profil: $name';
  }

  @override
  String get feedOriginalPoster => 'Autor objave';

  @override
  String get feedPostEmpty => 'Prvo dodaj fotografiju, video ili opis';

  @override
  String get feedPostNotFound => 'Ova objava više nije dostupna.';

  @override
  String get feedPostOptions => 'Opcije objave';

  @override
  String get feedPostTitle => 'Objava';

  @override
  String get feedPostUpdated => 'Objava je izmenjena';

  @override
  String get feedPosted => 'Objavljeno';

  @override
  String feedPostedBy(String name) {
    return 'objavio/la $name';
  }

  @override
  String get feedPrivateAccountNote =>
      'Tvoj nalog je privatan, pa će ovu objavu videti samo tvoji pratioci.';

  @override
  String get feedPublishing => 'Objavljivanje…';

  @override
  String feedReactionsAll(int count) {
    return 'Sve $count';
  }

  @override
  String get feedReactionsTitle => 'Reakcije';

  @override
  String get feedRemoveMedia => 'Ukloni';

  @override
  String get feedReorderHint => 'Zadrži i prevuci da promeniš redosled';

  @override
  String get feedReply => 'Odgovori';

  @override
  String feedReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odgovora',
      few: '$count odgovora',
      one: '1 odgovor',
    );
    return '$_temp0';
  }

  @override
  String feedReplyingTo(String name) {
    return 'Odgovaraš korisniku $name';
  }

  @override
  String get feedSending => 'Šalje se…';

  @override
  String get feedShowLess => 'Prikaži manje';

  @override
  String feedShowMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prikaži još $count odgovora',
      few: 'Prikaži još $count odgovora',
      one: 'Prikaži još 1 odgovor',
    );
    return '$_temp0';
  }

  @override
  String get feedShowParent => 'Prikaži nadređeni komentar';

  @override
  String get feedSortLabel => 'Sortiraj komentare';

  @override
  String get feedSortNew => 'Najnovije';

  @override
  String get feedSortOld => 'Najstarije';

  @override
  String get feedSortTop => 'Najbolje';

  @override
  String get feedTabExplore => 'Istraži';

  @override
  String get feedTabHome => 'Početna';

  @override
  String get feedThreadTitle => 'Nit';

  @override
  String feedUploadingProgress(int index, int count) {
    return 'Otpremanje $index od $count…';
  }

  @override
  String get feedVideo => 'Video';

  @override
  String get feedVisibilityFollowers => 'Pratioci';

  @override
  String get feedVisibilityFollowersHint =>
      'Samo tvoji pratioci mogu da vide ovu objavu';

  @override
  String get feedVisibilityLabel => 'Ko može da vidi';

  @override
  String get feedVisibilityPublic => 'Javno';

  @override
  String get feedVisibilityPublicHint => 'Svi mogu da vide ovu objavu';

  @override
  String get feedWriteReplyHint => 'Napiši odgovor…';

  @override
  String gymBoardCardNoRank(String gym) {
    return 'Pogledaj ko vodi u $gym';
  }

  @override
  String gymBoardCardRank(int rank, int total, String gym) {
    return '#$rank od $total u $gym';
  }

  @override
  String gymBoardCheckInsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dolazaka',
      few: '$count dolaska',
      one: '1 dolazak',
    );
    return '$_temp0';
  }

  @override
  String get gymBoardEmpty => 'Još nikog nema. Budi prvi!';

  @override
  String gymBoardGapCheckIns(int count, int rank) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dolazaka',
      few: '$count dolaska',
      one: '1 dolazak',
    );
    return 'Još $_temp0 do mesta #$rank';
  }

  @override
  String gymBoardGapWorkouts(int count, int rank) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '1 trening',
    );
    return 'Još $_temp0 do mesta #$rank';
  }

  @override
  String get gymBoardInfoHide =>
      'Ne želiš da se pojavljuješ? Isključi \"Prikaži me na tablama teretana\" u Podešavanjima.';

  @override
  String get gymBoardInfoMembers =>
      'Ovde se pojavljuju samo aktivni članovi teretane, a vide je samo članovi i tim teretane.';

  @override
  String get gymBoardInfoPeriod =>
      'Treninzi i Dolasci broje poslednjih 30 dana.';

  @override
  String get gymBoardInfoStreak =>
      'Niz rangira koliko treninga zaredom trenutno imaš. Preskočen planirani trening ili nedostignut nedeljni cilj prekida niz, osim ako ga zamrzavanje ne pokrije.';

  @override
  String get gymBoardInfoTitle => 'Kako rade table teretane';

  @override
  String get gymBoardInfoTooltip => 'Kako table rade';

  @override
  String get gymBoardLoadFailed => 'Tabla nije učitana.';

  @override
  String gymBoardNotMember(String gym) {
    return 'Table teretane su za članove teretane $gym.';
  }

  @override
  String get gymBoardNotOnCheckIns =>
      'Prijavi dolazak u teretanu da bi ušao na ovu tablu.';

  @override
  String get gymBoardNotOnStreak =>
      'Završi trening, započni niz i uđi na tablu.';

  @override
  String get gymBoardNotOnWorkouts => 'Upiši trening da bi ušao na ovu tablu.';

  @override
  String get gymBoardPeriodLast30 => 'Poslednjih 30 dana';

  @override
  String get gymBoardPeriodStreak => 'Treninga zaredom, trenutno';

  @override
  String get gymBoardTabCheckIns => 'Dolasci';

  @override
  String get gymBoardTabStreak => 'Niz';

  @override
  String get gymBoardTabWorkouts => 'Treninzi';

  @override
  String get gymBoardTiedAhead =>
      'Izjednačen si sa onima ispred. Još jedan i penješ se!';

  @override
  String get gymBoardTitle => 'Tabla teretane';

  @override
  String gymBoardWorkoutsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '1 trening',
    );
    return '$_temp0';
  }

  @override
  String get gymBoardYou => 'Ti';

  @override
  String get gymBoardYouLead => 'Ti si na vrhu. Odbrani mesto!';

  @override
  String gymBoardYourRank(int rank) {
    return 'Ti si #$rank';
  }

  @override
  String get mediaAdjustBrightness => 'Osvetljenost';

  @override
  String get mediaAdjustContrast => 'Kontrast';

  @override
  String get mediaAdjustFade => 'Izbledelost';

  @override
  String get mediaAdjustSaturation => 'Zasićenost';

  @override
  String get mediaAdjustTint => 'Nijansa';

  @override
  String get mediaAdjustVignette => 'Vinjeta';

  @override
  String get mediaAdjustWarmth => 'Toplina';

  @override
  String get mediaBackToTools => 'Nazad na alate';

  @override
  String mediaBatchNote(int count) {
    return 'Filteri i podešavanja ovde važe za svih $count stavki i zamenjuju njihove sopstvene. Video snimci se skraćuju pojedinačno.';
  }

  @override
  String get mediaCantEdit => 'Ovaj fajl ne može da se menja.';

  @override
  String get mediaDone => 'Gotovo';

  @override
  String get mediaEdit => 'Izmeni';

  @override
  String get mediaEditAll => 'Izmeni sve';

  @override
  String mediaEditAllTitle(int count) {
    return 'Izmeni sve ($count)';
  }

  @override
  String get mediaEditFailed =>
      'Izmene nisu primenjene. Pokušaj ponovo ili ih resetuj.';

  @override
  String mediaEditItem(int index) {
    return 'Izmeni stavku $index';
  }

  @override
  String get mediaEditTitle => 'Izmeni';

  @override
  String get mediaEdited => 'Izmenjeno';

  @override
  String get mediaFilterArctic => 'Arktik';

  @override
  String get mediaFilterDramatic => 'Dramatično';

  @override
  String get mediaFilterGolden => 'Zlatno';

  @override
  String get mediaFilterMatte => 'Mat';

  @override
  String get mediaFilterMono => 'Mono';

  @override
  String get mediaFilterNoir => 'Noar';

  @override
  String get mediaFilterNormal => 'Normalno';

  @override
  String get mediaFilterPunch => 'Snažno';

  @override
  String get mediaFilterRose => 'Roze';

  @override
  String get mediaFilterSepia => 'Sepija';

  @override
  String get mediaFilterStrength => 'Jačina';

  @override
  String get mediaFilterVintage => 'Vintidž';

  @override
  String get mediaFilterVivid => 'Živo';

  @override
  String get mediaHoldToCompare => 'Pritisni i drži da vidiš original';

  @override
  String get mediaOriginal => 'Original';

  @override
  String mediaProcessing(int index, int count) {
    return 'Primena izmena $index od $count…';
  }

  @override
  String get mediaReset => 'Resetuj';

  @override
  String get mediaResetAll => 'Resetuj sve izmene';

  @override
  String get mediaTabAdjust => 'Podešavanja';

  @override
  String get mediaTabFilter => 'Filter';

  @override
  String get mediaTabTrim => 'Skrati';

  @override
  String get mediaTrimEnd => 'Kraj isečka';

  @override
  String get mediaTrimPickVideo => 'Izaberi video za skraćivanje';

  @override
  String get mediaTrimStart => 'Početak isečka';

  @override
  String mediaTrimSummary(String start, String end, String length) {
    return '$start – $end · $length';
  }

  @override
  String get mediaTrimWindow => 'Isečak, prevuci da ga pomeriš';

  @override
  String get mediaUndo => 'Poništi';

  @override
  String mediaVideoNumber(int index) {
    return 'Video $index';
  }

  @override
  String get nativeHealthApple => 'Apple Health';

  @override
  String nativeHealthBpm(int bpm) {
    return '$bpm otk/min';
  }

  @override
  String nativeHealthConnect(String platform) {
    return 'Poveži $platform';
  }

  @override
  String get nativeHealthConnectSubtitle =>
      'Uvezi merenja težine, vidi korake, san, puls i kalorije sa sata i čuvaj tamo treninge i vodu.';

  @override
  String nativeHealthConnectedTo(String platform) {
    return 'Povezano sa $platform';
  }

  @override
  String nativeHealthDenied(String platform) {
    return 'Pristup za $platform nije odobren.';
  }

  @override
  String get nativeHealthDisconnect => 'Prekini vezu';

  @override
  String nativeHealthDisconnected(String platform) {
    return 'Veza sa $platform je prekinuta.';
  }

  @override
  String get nativeHealthDisconnectedIos =>
      'Veza je prekinuta. Da potpuno ukloniš pristup, otvori aplikaciju Zdravlje → svoj profil → Aplikacije → Gym Bro.';

  @override
  String nativeHealthFailed(String error) {
    return 'Povezivanje nije uspelo: $error';
  }

  @override
  String get nativeHealthGoogle => 'Health Connect';

  @override
  String get nativeHealthHrv => 'HRV';

  @override
  String get nativeHealthImportWeight => 'Uvoz merenja težine';

  @override
  String get nativeHealthImportWeightSubtitle =>
      'Nova iz poslednjih 30 dana, najviše jedno dnevno, samo za dane bez merenja.';

  @override
  String nativeHealthImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uvezeno $count merenja',
      few: 'Uvezena $count merenja',
      one: 'Uvezeno $count merenje',
      zero: 'Nema novih merenja',
    );
    return '$_temp0';
  }

  @override
  String get nativeHealthInstall => 'Instaliraj';

  @override
  String nativeHealthKcal(int kcal) {
    return '$kcal kcal';
  }

  @override
  String nativeHealthLastChecked(String when) {
    return 'Merenja poslednji put proverena $when';
  }

  @override
  String get nativeHealthLatest => 'poslednje';

  @override
  String nativeHealthMs(int ms) {
    return '$ms ms';
  }

  @override
  String get nativeHealthNeverChecked => 'Merenja još nisu proverena';

  @override
  String get nativeHealthNewAccess => 'Dozvoli puls i kalorije';

  @override
  String nativeHealthNewAccessSubtitle(String platform) {
    return '$platform sada može da deli i puls, aktivne kalorije, puls u mirovanju i HRV.';
  }

  @override
  String get nativeHealthNoData => 'Nema podataka';

  @override
  String get nativeHealthNotInstalled =>
      'Health Connect nije instaliran ili ga treba ažurirati.';

  @override
  String get nativeHealthOnThisDevice => 'Samo na ovom uređaju';

  @override
  String nativeHealthRecoverySemantics(String heartRate, String hrv) {
    return 'puls u mirovanju $heartRate, varijabilnost pulsa $hrv';
  }

  @override
  String get nativeHealthRestingHeartRate => 'Puls u mirovanju';

  @override
  String get nativeHealthSection => 'Zdravlje';

  @override
  String get nativeHealthShowActivity => 'Aktivnost na početnom ekranu';

  @override
  String get nativeHealthShowActivitySubtitle =>
      'Današnji koraci, sinoćnji san, puls u mirovanju i HRV na pregledu dana.';

  @override
  String get nativeHealthShowWorkoutStats => 'Puls i kalorije na treninzima';

  @override
  String get nativeHealthShowWorkoutStatsSubtitle =>
      'Prosečan i najviši puls i aktivne kalorije koje je sat zabeležio tokom svakog završenog treninga.';

  @override
  String get nativeHealthSleep => 'San';

  @override
  String nativeHealthSleepDuration(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get nativeHealthSleepLastNight => 'sinoć';

  @override
  String get nativeHealthSteps => 'Koraci';

  @override
  String get nativeHealthStepsToday => 'danas';

  @override
  String get nativeHealthSyncNow => 'Sinhronizuj';

  @override
  String nativeHealthTodaySemantics(String steps, String sleep) {
    return '$steps koraka danas, $sleep sna sinoć';
  }

  @override
  String nativeHealthWeighInNote(String platform) {
    return 'Iz aplikacije $platform';
  }

  @override
  String get nativeHealthWorkoutCalories => 'Aktivne kalorije';

  @override
  String get nativeHealthWorkoutHeartRate => 'Puls';

  @override
  String nativeHealthWorkoutHeartRateValue(int avg, int max) {
    return 'prosečno $avg · najviše $max otk/min';
  }

  @override
  String nativeHealthWorkoutSource(String platform) {
    return 'Puls i kalorije iz aplikacije $platform';
  }

  @override
  String get nativeHealthWriteWater => 'Čuvaj vodu';

  @override
  String get nativeHealthWriteWaterSubtitle => 'Svako uneto piće se čuva.';

  @override
  String get nativeHealthWriteWorkouts => 'Čuvaj treninge';

  @override
  String get nativeHealthWriteWorkoutsSubtitle =>
      'Završeni treninzi se čuvaju kao trening snage.';

  @override
  String get nativeRestAdd30 => '+30 s';

  @override
  String get nativeRestBody => 'Odmor između serija';

  @override
  String get nativeRestChannel => 'Tajmer odmora';

  @override
  String get nativeRestChannelDescription =>
      'Odbrojavanje između serija tokom treninga.';

  @override
  String nativeRestNext(String name) {
    return 'Sledeće: $name';
  }

  @override
  String get nativeRestOverBody => 'Vreme je za sledeću seriju';

  @override
  String get nativeRestOverTitle => 'Odmor je gotov';

  @override
  String get nativeRestSkip => 'Preskoči';

  @override
  String get nativeRestTitle => 'Odmor';

  @override
  String get nativeWidgetOpenApp => 'Otvori Gym Bro da osvežiš';

  @override
  String get nativeWidgetSignedOut => 'Prijavi se u Gym Bro';

  @override
  String get nativeWidgetStreak => 'Niz';

  @override
  String get nativeWidgetToday => 'Danas';

  @override
  String get nutritionAdd => 'Dodaj';

  @override
  String get nutritionAddFoodItem => 'Dodaj namirnicu';

  @override
  String get nutritionAddFoodTitle => 'Dodaj hranu';

  @override
  String get nutritionAddImage => 'Dodaj sliku';

  @override
  String get nutritionAddIngredient => 'Dodaj sastojak';

  @override
  String get nutritionAddMineral => 'Dodaj mineral';

  @override
  String nutritionAddNamed(String name) {
    return 'Dodaj: $name';
  }

  @override
  String get nutritionAddPhoto => 'Dodaj fotografiju';

  @override
  String get nutritionAddRecipe => 'Dodaj recept';

  @override
  String get nutritionAddSlot => 'Dodaj obrok';

  @override
  String get nutritionAddStep => 'Dodaj korak';

  @override
  String nutritionAddToSlot(String slot) {
    return 'Dodaj u: $slot';
  }

  @override
  String get nutritionAddVideo => 'Dodaj video';

  @override
  String get nutritionAddVitamin => 'Dodaj vitamin';

  @override
  String get nutritionAllMineralsAdded => 'Svi minerali su već dodati';

  @override
  String get nutritionAllSlotsAdded => 'Svi obroci su već dodati';

  @override
  String get nutritionAllVitaminsAdded => 'Svi vitamini su već dodati';

  @override
  String get nutritionAmount => 'Količina';

  @override
  String get nutritionAssign => 'Dodeli';

  @override
  String get nutritionAssignMealPlanTitle => 'Dodeli plan ishrane';

  @override
  String nutritionAssignPlanToQuestion(String plan, String name) {
    return 'Dodeliti „$plan” korisniku: $name?';
  }

  @override
  String nutritionAssignPlanToSelfQuestion(String plan) {
    return 'Dodeliti „$plan” sebi?';
  }

  @override
  String get nutritionAssignTo => 'Dodeli';

  @override
  String nutritionAssignedBy(String name) {
    return 'Dodela od: $name';
  }

  @override
  String get nutritionAssignedByMe => 'Koje dodeljujem';

  @override
  String nutritionAssignedOn(String date) {
    return 'Dodeljeno $date';
  }

  @override
  String get nutritionAssignedToMe => 'Dodeljeni meni';

  @override
  String nutritionAssignmentFor(String name) {
    return 'Za: $name';
  }

  @override
  String nutritionBarcodeExample(String example) {
    return 'npr. $example';
  }

  @override
  String nutritionBarcodeNotFound(String code) {
    return 'Nije pronađen proizvod za bar-kod $code';
  }

  @override
  String get nutritionBarcodeOptional => 'Bar-kod (opciono)';

  @override
  String nutritionBarcodeValue(String code) {
    return 'Bar-kod $code';
  }

  @override
  String get nutritionBasicInfo => 'Osnovni podaci';

  @override
  String get nutritionBrandOptional => 'Brend (opciono)';

  @override
  String get nutritionCalories => 'Kalorije';

  @override
  String get nutritionCameraAccessOff => 'Pristup kameri je isključen';

  @override
  String get nutritionCameraAccessOffHint =>
      'Dozvoli Gym Bro aplikaciji pristup kameri u podešavanjima uređaja da bi skenirao bar-kodove ili ručno unesi kod.';

  @override
  String get nutritionCameraUnavailable => 'Kamera nije dostupna';

  @override
  String get nutritionCameraUnavailableHint =>
      'Kamera nije mogla da se pokrene. Možeš ručno da uneseš broj bar-koda.';

  @override
  String get nutritionCancelEditing => 'Otkaži izmenu';

  @override
  String get nutritionCannotBeUndone => 'Ovo ne može da se poništi.';

  @override
  String get nutritionCarbs => 'Ugljeni hidrati';

  @override
  String get nutritionCarbsLetter => 'U';

  @override
  String get nutritionCarbsShort => 'UH';

  @override
  String nutritionChooseDailyPlanFor(String week, String day) {
    return 'Izaberi dnevni plan za $week, $day';
  }

  @override
  String get nutritionClearSearch => 'Obriši pretragu';

  @override
  String get nutritionClearStartDate => 'Obriši datum početka';

  @override
  String get nutritionClearUnassign => 'Obriši / ukloni dodelu';

  @override
  String get nutritionComment => 'Komentariši';

  @override
  String nutritionCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentara',
      few: '$count komentara',
      one: '$count komentar',
    );
    return '$_temp0';
  }

  @override
  String get nutritionCommentOptions => 'Opcije komentara';

  @override
  String get nutritionComments => 'Komentari';

  @override
  String nutritionCommentsWithCount(int count) {
    return 'Komentari ($count)';
  }

  @override
  String nutritionCommunityTitle(String business) {
    return '$business · Zajednica';
  }

  @override
  String get nutritionComputedPerServing => 'Izračunato po porciji';

  @override
  String get nutritionCookMinLabel => 'Kuvanje (min)';

  @override
  String get nutritionCreate => 'Napravi';

  @override
  String get nutritionCreateItem => 'Napravi namirnicu';

  @override
  String nutritionDailyAveragePlannedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dnevni prosek · $count planiranih dana',
      few: 'Dnevni prosek · $count planirana dana',
      one: 'Dnevni prosek · $count planiran dan',
    );
    return '$_temp0';
  }

  @override
  String nutritionDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      few: '$count dana',
      one: '$count dan',
    );
    return 'pre $_temp0';
  }

  @override
  String nutritionDaysPlannedOfSeven(int count) {
    return 'Planirano $count od 7 dana';
  }

  @override
  String get nutritionDeleteCommentTitle => 'Obrisati komentar?';

  @override
  String get nutritionDeleteFoodItemTitle => 'Obrisati namirnicu?';

  @override
  String nutritionDeleteMealPlanMessage(String name) {
    return 'Trajno ukloniti „$name”? Sve dodele ovog plana takođe će biti uklonjene.';
  }

  @override
  String get nutritionDeleteMealPlanTitle => 'Obrisati plan ishrane?';

  @override
  String get nutritionDeletePost => 'Obriši objavu';

  @override
  String get nutritionDeletePostTitle => 'Obrisati objavu?';

  @override
  String get nutritionDeleteRecipeTitle => 'Obrisati recept?';

  @override
  String get nutritionDeletedUser => 'Obrisan korisnik';

  @override
  String get nutritionDescription => 'Opis';

  @override
  String get nutritionDragToReorder => 'Prevuci za promenu redosleda';

  @override
  String get nutritionDrinkBeer => 'Pivo';

  @override
  String get nutritionDrinkBlackTea => 'Crni čaj';

  @override
  String get nutritionDrinkCider => 'Sajder';

  @override
  String get nutritionDrinkCocktail => 'Koktel';

  @override
  String get nutritionDrinkCoffee => 'Kafa';

  @override
  String get nutritionDrinkDairyMilk => 'Mleko';

  @override
  String get nutritionDrinkEnergy => 'Energetsko piće';

  @override
  String get nutritionDrinkEspresso => 'Espreso';

  @override
  String get nutritionDrinkFlavouredWater => 'Aromatizovana voda';

  @override
  String get nutritionDrinkFruitJuice => 'Voćni sok';

  @override
  String get nutritionDrinkGreenTea => 'Zeleni čaj';

  @override
  String get nutritionDrinkHerbalTea => 'Biljni čaj';

  @override
  String get nutritionDrinkIsotonic => 'Izotonik';

  @override
  String get nutritionDrinkKefir => 'Kefir';

  @override
  String get nutritionDrinkKombucha => 'Kombuha';

  @override
  String get nutritionDrinkMealReplacement => 'Zamena za obrok';

  @override
  String get nutritionDrinkPlantMilk => 'Biljno mleko';

  @override
  String get nutritionDrinkProteinShake => 'Proteinski šejk';

  @override
  String get nutritionDrinkShake => 'Šejk';

  @override
  String get nutritionDrinkSmoothie => 'Smuti';

  @override
  String get nutritionDrinkSoda => 'Gazirani sok';

  @override
  String get nutritionDrinkSparklingWater => 'Gazirana voda';

  @override
  String get nutritionDrinkSpirit => 'Žestoko piće';

  @override
  String get nutritionDrinkSports => 'Sportski napitak';

  @override
  String get nutritionDrinkStillWater => 'Negazirana voda';

  @override
  String get nutritionDrinkVegetableJuice => 'Sok od povrća';

  @override
  String get nutritionDrinkWine => 'Vino';

  @override
  String get nutritionDuration => 'Trajanje';

  @override
  String get nutritionEditAmountOrMeal => 'Izmeni količinu ili obrok';

  @override
  String get nutritionEditDailyPlanTitle => 'Izmeni dnevni plan';

  @override
  String get nutritionEditFoodItemTitle => 'Izmeni namirnicu';

  @override
  String get nutritionEditMealPlanTitle => 'Izmeni plan ishrane';

  @override
  String get nutritionEditMicronutrients => 'Izmeni mikronutrijente';

  @override
  String get nutritionEditPost => 'Izmeni objavu';

  @override
  String get nutritionEditPostTitle => 'Izmeni objavu';

  @override
  String get nutritionEditRecipeTitle => 'Izmeni recept';

  @override
  String get nutritionEdited => 'Izmenjeno';

  @override
  String get nutritionEditedLower => 'izmenjeno';

  @override
  String get nutritionEditingComment => 'Izmena komentara';

  @override
  String nutritionEndsOn(String date) {
    return 'Završava se $date';
  }

  @override
  String get nutritionEnterBarcode => 'Unesi bar-kod';

  @override
  String get nutritionEnterCodeManually => 'Unesi kod ručno';

  @override
  String get nutritionEnterPositiveNumber => 'Unesi pozitivan broj';

  @override
  String get nutritionEnterValidNumber => 'Unesi ispravan broj';

  @override
  String get nutritionFat => 'Masti';

  @override
  String get nutritionFatLetter => 'M';

  @override
  String get nutritionFiber => 'Vlakna';

  @override
  String nutritionFiberNoTargets(int fiber) {
    return 'Vlakna $fiber g · Nema ciljeva iz plana ishrane za ovaj dan';
  }

  @override
  String nutritionFiberWithTargets(int fiber, int target) {
    return 'Vlakna $fiber / $target g · Ciljevi iz tvog plana ishrane';
  }

  @override
  String get nutritionFilterAll => 'Sve';

  @override
  String get nutritionFoodBabyFood => 'Hrana za bebe';

  @override
  String get nutritionFoodBaking => 'Sastojci za pečenje';

  @override
  String get nutritionFoodBeans => 'Pasulj i mahunarke';

  @override
  String get nutritionFoodBeef => 'Govedina';

  @override
  String get nutritionFoodBiscuitCookie => 'Keks';

  @override
  String get nutritionFoodBreadBakery => 'Hleb i peciva';

  @override
  String get nutritionFoodButter => 'Puter';

  @override
  String get nutritionFoodCanned => 'Konzervirana hrana';

  @override
  String get nutritionFoodCerealBar => 'Musli pločica';

  @override
  String get nutritionFoodCheese => 'Sir';

  @override
  String get nutritionFoodChips => 'Čips';

  @override
  String get nutritionFoodChocolateCandy => 'Čokolada i slatkiši';

  @override
  String get nutritionFoodCorn => 'Kukuruz';

  @override
  String get nutritionFoodCream => 'Pavlaka';

  @override
  String get nutritionFoodDiary => 'Dnevnik ishrane';

  @override
  String get nutritionFoodDressing => 'Dresing';

  @override
  String get nutritionFoodEgg => 'Jaja';

  @override
  String get nutritionFoodFish => 'Riba';

  @override
  String get nutritionFoodFrozen => 'Smrznuta hrana';

  @override
  String get nutritionFoodFruit => 'Voće';

  @override
  String get nutritionFoodGameMeat => 'Divljač';

  @override
  String get nutritionFoodGrainCereal => 'Žitarice';

  @override
  String get nutritionFoodHerbFresh => 'Sveže začinsko bilje';

  @override
  String get nutritionFoodJamSpread => 'Džem i namazi';

  @override
  String get nutritionFoodLamb => 'Jagnjetina';

  @override
  String get nutritionFoodLentils => 'Sočivo';

  @override
  String get nutritionFoodMilk => 'Mleko';

  @override
  String get nutritionFoodMushroom => 'Pečurke';

  @override
  String get nutritionFoodNuts => 'Orašasti plodovi';

  @override
  String get nutritionFoodOilFat => 'Ulja i masti';

  @override
  String get nutritionFoodPastaNoodle => 'Testenina';

  @override
  String get nutritionFoodPlantMilk => 'Biljno mleko';

  @override
  String get nutritionFoodPork => 'Svinjetina';

  @override
  String get nutritionFoodPotatoTuber => 'Krompir i krtole';

  @override
  String get nutritionFoodPoultry => 'Piletina i živina';

  @override
  String get nutritionFoodProcessedMeat => 'Mesne prerađevine';

  @override
  String get nutritionFoodReadyMeal => 'Gotovo jelo';

  @override
  String get nutritionFoodRice => 'Pirinač';

  @override
  String get nutritionFoodSauceCondiment => 'Sosevi i dodaci';

  @override
  String get nutritionFoodSeafood => 'Morski plodovi';

  @override
  String get nutritionFoodSeeds => 'Semenke';

  @override
  String get nutritionFoodSnackBar => 'Snek pločica';

  @override
  String get nutritionFoodSupplementPowder => 'Suplement u prahu';

  @override
  String get nutritionFoodSweetener => 'Zaslađivač';

  @override
  String get nutritionFoodVegetable => 'Povrće';

  @override
  String get nutritionFoodYogurt => 'Jogurt';

  @override
  String get nutritionFoods => 'Namirnice';

  @override
  String nutritionHoursAgo(int count) {
    return 'pre $count h';
  }

  @override
  String get nutritionImageUrl => 'URL slike';

  @override
  String get nutritionImages => 'Slike';

  @override
  String nutritionImportedFromOff(String name) {
    return 'Uvezeno „$name” iz Open Food Facts baze. Proveri vrednosti pre nego što se osloniš na njih.';
  }

  @override
  String get nutritionIngredients => 'Sastojci';

  @override
  String get nutritionInstructionHint => 'Uputstvo…';

  @override
  String get nutritionItemFallback => 'Stavka';

  @override
  String get nutritionJustNow => 'Upravo sad';

  @override
  String get nutritionKcal => 'kcal';

  @override
  String nutritionKcalEatenSemantics(int eaten) {
    return 'Unete kalorije: $eaten kcal';
  }

  @override
  String nutritionKcalLeft(int count) {
    return 'još $count';
  }

  @override
  String nutritionKcalOver(int count) {
    return '$count preko';
  }

  @override
  String nutritionKcalPer100(int kcal, String per100) {
    return '$kcal kcal $per100';
  }

  @override
  String nutritionKcalPerServing(int kcal) {
    return '$kcal kcal po porciji';
  }

  @override
  String get nutritionKcalPerServingLabel => 'kcal po porciji';

  @override
  String nutritionKcalRingSemantics(int eaten, int target) {
    return 'Kalorije: $eaten od $target kcal';
  }

  @override
  String nutritionKcalValue(int kcal) {
    return '$kcal kcal';
  }

  @override
  String nutritionLabelWithUnit(String label, String unit) {
    return '$label ($unit)';
  }

  @override
  String get nutritionLike => 'Sviđa mi se';

  @override
  String nutritionLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sviđanja',
      few: '$count sviđanja',
      one: '$count sviđanje',
      zero: 'Nema sviđanja',
    );
    return '$_temp0';
  }

  @override
  String get nutritionLoadMore => 'Učitaj još';

  @override
  String get nutritionLogAction => 'Zabeleži';

  @override
  String get nutritionLogAnyway => 'Ipak zabeleži';

  @override
  String get nutritionLogPlannedAllDuplicateWarning =>
      'Neki obroci već imaju unose za danas. Planirane stavke biće dodate pored njih.';

  @override
  String get nutritionLogPlannedMeals => 'Zabeleži planirane obroke';

  @override
  String get nutritionLogPlannedMealsQuestion => 'Zabeležiti planirane obroke?';

  @override
  String nutritionLogPlannedSlotDuplicateWarning(String slot) {
    return '$slot već ima unose. Planirane stavke biće dodate pored njih.';
  }

  @override
  String get nutritionLogToDiary => 'Upiši u dnevnik';

  @override
  String get nutritionLogToToday => 'Zabeleži za danas';

  @override
  String nutritionLoggedItemToSlot(String name, String slot) {
    return '$name dodato u: $slot';
  }

  @override
  String nutritionLoggedPlannedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zabeleženo $count planiranih stavki',
      few: 'Zabeležene $count planirane stavke',
      one: 'Zabeležena $count planirana stavka',
    );
    return '$_temp0';
  }

  @override
  String nutritionLoggedToSlot(String slot) {
    return 'Dodato u: $slot';
  }

  @override
  String get nutritionLookUp => 'Pretraži';

  @override
  String get nutritionLookingUpProduct => 'Tražim proizvod…';

  @override
  String get nutritionMacronutrients => 'Makronutrijenti';

  @override
  String get nutritionMeal => 'Obrok';

  @override
  String nutritionMealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obroka',
      few: '$count obroka',
      one: '$count obrok',
    );
    return '$_temp0';
  }

  @override
  String get nutritionMealPlanFallback => 'Plan ishrane';

  @override
  String get nutritionMealPlansTitle => 'Planovi ishrane';

  @override
  String get nutritionMealSlots => 'Obroci';

  @override
  String get nutritionMemberFallback => 'člana';

  @override
  String get nutritionMicronutrients => 'Mikronutrijenti';

  @override
  String nutritionMicronutrientsOptionalHint(String per100) {
    return 'Opciono. Količine $per100.';
  }

  @override
  String get nutritionMine => 'Moje';

  @override
  String get nutritionMineral => 'Mineral';

  @override
  String get nutritionMinerals => 'Minerali';

  @override
  String nutritionMinutesAgo(int count) {
    return 'pre $count min';
  }

  @override
  String get nutritionMoveToMeal => 'Premesti u obrok';

  @override
  String get nutritionMyself => 'Sebi';

  @override
  String get nutritionNameRequiredLabel => 'Naziv *';

  @override
  String get nutritionNewDailyPlanMenu => 'Novi dnevni plan';

  @override
  String get nutritionNewDailyPlanTitle => 'Novi dnevni plan';

  @override
  String get nutritionNewFoodItemTitle => 'Nova namirnica';

  @override
  String get nutritionNewMealPlanTitle => 'Novi plan ishrane';

  @override
  String get nutritionNewPost => 'Nova objava';

  @override
  String get nutritionNewRecipeTitle => 'Novi recept';

  @override
  String get nutritionNextDay => 'Sledeći dan';

  @override
  String get nutritionNoAssignmentsByMe =>
      'Nema planova ishrane koje si dodelio drugima';

  @override
  String get nutritionNoAssignmentsToMe =>
      'Još ti nije dodeljen nijedan plan ishrane';

  @override
  String get nutritionNoCommentsYet => 'Još nema komentara';

  @override
  String get nutritionNoDailyPlansFound => 'Nema pronađenih dnevnih planova';

  @override
  String get nutritionNoEntries => 'Nema unosa';

  @override
  String get nutritionNoEntriesYet => 'Još nema unosa';

  @override
  String get nutritionNoFoodItemsFound => 'Nema pronađenih namirnica';

  @override
  String get nutritionNoFoodsFound => 'Nema pronađenih namirnica';

  @override
  String get nutritionNoFoodsFoundHint =>
      'Probaj drugu pretragu ili skeniraj bar-kod proizvoda.';

  @override
  String get nutritionNoIngredientsYet => 'Još nema dodatih sastojaka';

  @override
  String get nutritionNoMealPlansFound => 'Nema pronađenih planova ishrane';

  @override
  String get nutritionNoMealsYet => 'Još nema dodatih obroka';

  @override
  String get nutritionNoMembersMatch => 'Nijedan član ne odgovara pretrazi';

  @override
  String get nutritionNoMembersToCoach =>
      'Nema članova koje treniraš. Ovde se prikazuju članovi teretana u kojima radiš ili treniraš.';

  @override
  String get nutritionNoMicronutrients =>
      'Za ovu namirnicu nisu uneti vitamini ni minerali.';

  @override
  String get nutritionNoMicronutrientsAdded =>
      'Nema dodatih vitamina ni minerala';

  @override
  String get nutritionNoOwnMealPlans => 'Još nemaš nijedan svoj plan ishrane';

  @override
  String get nutritionNoPostsYet => 'Još nema objava';

  @override
  String get nutritionNoRecipesFound => 'Nema pronađenih recepata';

  @override
  String get nutritionNoResults => 'Nema rezultata';

  @override
  String get nutritionNoStepsYet => 'Još nema dodatih koraka';

  @override
  String get nutritionNoteOptional => 'Napomena (opciono)';

  @override
  String get nutritionNothingLogged => 'Ništa nije zabeleženo';

  @override
  String get nutritionNothingLoggedThisDay =>
      'Za ovaj dan nije zabeležena hrana.';

  @override
  String get nutritionNothingPlanned => 'Ništa nije planirano';

  @override
  String get nutritionNutrient => 'Nutrijent';

  @override
  String nutritionNutrientListLoadFailed(String error) {
    return 'Učitavanje liste nutrijenata nije uspelo: $error';
  }

  @override
  String nutritionOfTargetKcal(int target) {
    return 'od $target kcal';
  }

  @override
  String nutritionPcfGrams(int protein, int carbs, int fat) {
    return 'P ${protein}g · U ${carbs}g · M ${fat}g';
  }

  @override
  String nutritionPcfShort(int protein, int carbs, int fat) {
    return 'P $protein · U $carbs · M $fat';
  }

  @override
  String nutritionPer100Unit(String unit) {
    return 'na 100$unit';
  }

  @override
  String get nutritionPerServing => 'po porciji';

  @override
  String nutritionPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotografija',
      few: '$count fotografije',
      one: '$count fotografija',
    );
    return '$_temp0';
  }

  @override
  String nutritionPhotoOf(String name) {
    return 'Fotografija: $name';
  }

  @override
  String get nutritionPickDate => 'Izaberi datum';

  @override
  String nutritionPlanAssignedTo(String plan, String name) {
    return '„$plan” dodeljen korisniku: $name';
  }

  @override
  String nutritionPlanAssignedToSelf(String plan) {
    return '„$plan” je dodeljen tebi';
  }

  @override
  String get nutritionPlanNameRequiredLabel => 'Naziv plana *';

  @override
  String nutritionPlannedSummary(String items, int kcal) {
    return 'Planirano: $items · $kcal kcal';
  }

  @override
  String get nutritionPointCameraAtBarcode =>
      'Usmeri kameru ka bar-kodu proizvoda';

  @override
  String get nutritionPostAction => 'Objavi';

  @override
  String get nutritionPostPhoto => 'Fotografija iz objave';

  @override
  String nutritionPostPhotoOf(int index, int count) {
    return 'Fotografija $index od $count';
  }

  @override
  String get nutritionPrepMinLabel => 'Priprema (min)';

  @override
  String get nutritionPreviousDay => 'Prethodni dan';

  @override
  String get nutritionPrivate => 'Privatno';

  @override
  String get nutritionProductNotFound => 'Proizvod nije pronađen';

  @override
  String nutritionProductNotFoundMessage(String code) {
    return 'Nema podataka za bar-kod $code. Da li želiš sam da napraviš namirnicu?';
  }

  @override
  String get nutritionProtein => 'Proteini';

  @override
  String get nutritionProteinLetter => 'P';

  @override
  String get nutritionPublic => 'Javno';

  @override
  String get nutritionQtyShort => 'Kol.';

  @override
  String get nutritionQuantity => 'Količina';

  @override
  String nutritionRecipeCookTime(int minutes) {
    return 'Kuvanje $minutes min';
  }

  @override
  String get nutritionRecipeFallback => 'Recept';

  @override
  String get nutritionRecipeNameRequiredLabel => 'Naziv recepta *';

  @override
  String nutritionRecipePrepTime(int minutes) {
    return 'Priprema $minutes min';
  }

  @override
  String get nutritionRecipes => 'Recepti';

  @override
  String get nutritionRemove => 'Ukloni';

  @override
  String nutritionRemoveAssignmentMessage(String name) {
    return '„$name” više neće biti dodeljen.';
  }

  @override
  String get nutritionRemoveAssignmentTitle => 'Ukloniti dodelu?';

  @override
  String get nutritionRemoveImage => 'Ukloni sliku';

  @override
  String get nutritionRemoveIngredient => 'Ukloni sastojak';

  @override
  String nutritionRemoveNamed(String name) {
    return 'Ukloni: $name';
  }

  @override
  String nutritionRemovePermanently(String name) {
    return 'Trajno ukloniti „$name”?';
  }

  @override
  String get nutritionRemovePhoto => 'Ukloni fotografiju';

  @override
  String get nutritionRemoveSlot => 'Ukloni obrok';

  @override
  String get nutritionRemoveStep => 'Ukloni korak';

  @override
  String get nutritionRemoveVideo => 'Ukloni video';

  @override
  String nutritionRemovedItem(String name) {
    return 'Uklonjeno: $name';
  }

  @override
  String get nutritionRestFree => 'Odmor / slobodno';

  @override
  String get nutritionSaveComment => 'Sačuvaj komentar';

  @override
  String get nutritionScanBarcode => 'Skeniraj bar-kod';

  @override
  String get nutritionSchedule => 'Raspored';

  @override
  String get nutritionSearchDailyPlansHint => 'Pretraži dnevne planove…';

  @override
  String get nutritionSearchFoodItemsHint => 'Pretraži namirnice…';

  @override
  String get nutritionSearchFoodsAndRecipes => 'Pretraži namirnice i recepte';

  @override
  String get nutritionSearchHint => 'Pretraži…';

  @override
  String get nutritionSearchMealPlansHint => 'Pretraži planove ishrane…';

  @override
  String get nutritionSearchMembersHint => 'Pretraži članove…';

  @override
  String get nutritionSearchRecipesHint => 'Pretraži recepte…';

  @override
  String get nutritionSelectMealSlot => 'Izaberi obrok';

  @override
  String get nutritionSelfAssigned => 'Samostalno dodeljen';

  @override
  String get nutritionSendComment => 'Pošalji komentar';

  @override
  String get nutritionServingUnit => 'Jedinica mere';

  @override
  String get nutritionServings => 'Porcije';

  @override
  String nutritionServingsAmount(num count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$amount porcija',
      few: '$amount porcije',
      one: '$amount porcija',
    );
    return '$_temp0';
  }

  @override
  String get nutritionServingsRequiredLabel => 'Broj porcija *';

  @override
  String get nutritionSetAsThumbnail => 'Postavi kao naslovnu sliku';

  @override
  String get nutritionShareHint => 'Šta želiš da podeliš?';

  @override
  String get nutritionSlotAfternoonSnack => 'Popodnevna užina';

  @override
  String get nutritionSlotBreakfast => 'Doručak';

  @override
  String get nutritionSlotDinner => 'Večera';

  @override
  String get nutritionSlotEveningSnack => 'Večernja užina';

  @override
  String get nutritionSlotLunch => 'Ručak';

  @override
  String get nutritionSlotMorningSnack => 'Jutarnja užina';

  @override
  String get nutritionSlotPostWorkout => 'Posle treninga';

  @override
  String get nutritionSlotPreWorkout => 'Pre treninga';

  @override
  String get nutritionSpiceBlend => 'Mešavina začina';

  @override
  String get nutritionSpiceDriedHerb => 'Sušeno začinsko bilje';

  @override
  String get nutritionSpiceDryMarinade => 'Suva marinada';

  @override
  String get nutritionSpiceExtract => 'Ekstrakt / esencija';

  @override
  String get nutritionSpiceGround => 'Mleveni začin';

  @override
  String get nutritionSpicePepper => 'Biber';

  @override
  String get nutritionSpiceRub => 'Začinska mešavina za meso';

  @override
  String get nutritionSpiceSalt => 'So';

  @override
  String get nutritionSpiceSeed => 'Seme začina';

  @override
  String get nutritionSpiceWhole => 'Začin u zrnu';

  @override
  String get nutritionStartConversation => 'Započni razgovor ispod.';

  @override
  String get nutritionStartDateOptional => 'Datum početka (opciono)';

  @override
  String nutritionStartsOn(String date) {
    return 'Počinje $date';
  }

  @override
  String get nutritionStepImageUrlOptional => 'URL slike za korak (opciono)';

  @override
  String nutritionStepNumber(int number) {
    return 'Korak $number';
  }

  @override
  String nutritionStepPhoto(int number) {
    return 'Fotografija za korak $number';
  }

  @override
  String get nutritionSteps => 'Koraci';

  @override
  String get nutritionSubtypeOther => 'Ostalo';

  @override
  String get nutritionSubtypeRequiredLabel => 'Podtip *';

  @override
  String get nutritionSystem => 'Sistemski';

  @override
  String get nutritionTabAssigned => 'Dodeljeni';

  @override
  String get nutritionTabDailyPlans => 'Dnevni planovi';

  @override
  String get nutritionTabFood => 'Namirnice';

  @override
  String get nutritionTabMyDailyPlans => 'Moji dnevni planovi';

  @override
  String get nutritionTabMyFood => 'Moje namirnice';

  @override
  String get nutritionTabMyLibrary => 'Moja biblioteka';

  @override
  String get nutritionTabMyMealPlans => 'Moji planovi ishrane';

  @override
  String get nutritionTabMyRecipes => 'Moji recepti';

  @override
  String get nutritionTabPlans => 'Planovi';

  @override
  String get nutritionThumbnail => 'Naslovna slika';

  @override
  String get nutritionTitleOptional => 'Naslov (opciono)';

  @override
  String get nutritionTomorrow => 'Sutra';

  @override
  String get nutritionTorchOff => 'Isključi baterijsku lampu';

  @override
  String get nutritionTorchOn => 'Uključi baterijsku lampu';

  @override
  String get nutritionTotals => 'Ukupno';

  @override
  String get nutritionTryAnotherSearch => 'Probaj drugi pojam za pretragu.';

  @override
  String get nutritionType => 'Tip';

  @override
  String get nutritionTypeDrink => 'Piće';

  @override
  String get nutritionTypeFood => 'Hrana';

  @override
  String get nutritionTypeSpice => 'Začin';

  @override
  String get nutritionUnassigned => 'Nije dodeljeno';

  @override
  String get nutritionUnit => 'Jedinica';

  @override
  String get nutritionUnitServings => 'porcije';

  @override
  String get nutritionUnlike => 'Ukloni sviđanje';

  @override
  String get nutritionUploadPhoto => 'Otpremi fotografiju';

  @override
  String nutritionUsersDiary(String name) {
    return 'Dnevnik ishrane: $name';
  }

  @override
  String nutritionValuesPer(String per100) {
    return 'Vrednosti $per100';
  }

  @override
  String nutritionVideoNumber(int number) {
    return 'Video $number';
  }

  @override
  String get nutritionVideoUrl => 'URL videa';

  @override
  String get nutritionVideos => 'Video snimci';

  @override
  String get nutritionVisibleToAllUsers => 'Vidljivo svim korisnicima';

  @override
  String get nutritionVitamin => 'Vitamin';

  @override
  String get nutritionVitamins => 'Vitamini';

  @override
  String nutritionWeekDay(int week, int day) {
    return 'Nedelja $week · Dan $day';
  }

  @override
  String nutritionWeekNumber(int number) {
    return 'Nedelja $number';
  }

  @override
  String nutritionWeeksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nedelja',
      few: '$count nedelje',
      one: '$count nedelja',
    );
    return '$_temp0';
  }

  @override
  String nutritionWeeksShort(int count) {
    return '$count ned.';
  }

  @override
  String get nutritionWriteCommentHint => 'Napiši komentar…';

  @override
  String get nutritionWriteSomethingFirst => 'Prvo nešto napiši';

  @override
  String get nutritionYesterday => 'Juče';

  @override
  String get nutritionYourCoachFallback => 'tvoj trener';

  @override
  String get nutritionYours => 'Tvoj';

  @override
  String get onboardingBack => 'Nazad';

  @override
  String get onboardingBodyBody =>
      'Nije obavezno. Na osnovu ovoga postavljamo cilj za vodu i liniju cilja na grafikonu težine.';

  @override
  String get onboardingBodyTitle => 'O tebi';

  @override
  String get onboardingContinue => 'Nastavi';

  @override
  String get onboardingCurrentWeight => 'Trenutna težina';

  @override
  String get onboardingDaysBody =>
      'Izaberi broj koji možeš da održiš. Doslednost je važnija od intenziteta.';

  @override
  String get onboardingDaysEasy => 'Lagan početak';

  @override
  String get onboardingDaysIntense => 'Ozbiljna posvećenost';

  @override
  String get onboardingDaysSteady => 'Solidna rutina';

  @override
  String get onboardingDaysStreak =>
      'Ispuni ga svake nedelje da bi tvoj niz ostao živ. Planovi se takođe računaju.';

  @override
  String get onboardingDaysTitle => 'Koliko dana nedeljno ćeš trenirati?';

  @override
  String onboardingDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana nedeljno',
      few: '$count dana nedeljno',
      one: '$count dan nedeljno',
    );
    return '$_temp0';
  }

  @override
  String get onboardingDoneBody =>
      'Ovo je tvoje podešavanje. Dodirni bilo šta da promeniš.';

  @override
  String get onboardingDoneTitle => 'Sve je spremno!';

  @override
  String get onboardingFinish => 'Idemo';

  @override
  String get onboardingGoalBody => 'Izaberi ono što ti je sada najvažnije.';

  @override
  String get onboardingGoalBuildMuscle => 'Izgradnja mišića';

  @override
  String get onboardingGoalBuildMuscleHint => 'Dodaj masu i oblik';

  @override
  String get onboardingGoalEndurance => 'Izdržljivost';

  @override
  String get onboardingGoalEnduranceHint => 'Traj duže i oporavljaj se brže';

  @override
  String get onboardingGoalGetStronger => 'Veća snaga';

  @override
  String get onboardingGoalGetStrongerHint => 'Diži više i obaraj rekorde';

  @override
  String get onboardingGoalLoseFat => 'Gubitak masti';

  @override
  String get onboardingGoalLoseFatHint => 'Istanji se i oseti se lakše';

  @override
  String get onboardingGoalStayFit => 'Ostani u formi';

  @override
  String get onboardingGoalStayFitHint => 'Budi zdrav, aktivan i u pokretu';

  @override
  String get onboardingGoalTitle => 'Koji ti je glavni cilj?';

  @override
  String get onboardingGoalWeight => 'Ciljna težina';

  @override
  String get onboardingGoalWeightSuggested =>
      'Predlog za tvoj cilj. Promeni ga ili obriši.';

  @override
  String get onboardingOptional => 'Nije obavezno';

  @override
  String onboardingProgress(int current, int total) {
    return 'Korak $current od $total';
  }

  @override
  String get onboardingRedo => 'Ponovo podesi';

  @override
  String get onboardingRedoSubtitle => 'Cilj, dani treninga, težina i voda';

  @override
  String get onboardingSaveFailed =>
      'Podešavanje nije sačuvano. Pitaćemo te ponovo sledeći put.';

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingStart => 'Kreni';

  @override
  String get onboardingSummaryDays => 'Trening';

  @override
  String get onboardingSummaryGoal => 'Cilj';

  @override
  String onboardingSummaryGoalOnly(String goal) {
    return 'Cilj: $goal';
  }

  @override
  String get onboardingSummaryNotSet => 'Nije podešeno';

  @override
  String get onboardingSummaryWater => 'Voda';

  @override
  String onboardingSummaryWaterAuto(String amount) {
    return '$amount dnevno (automatski)';
  }

  @override
  String onboardingSummaryWaterCustom(String amount) {
    return '$amount dnevno';
  }

  @override
  String get onboardingSummaryWeight => 'Težina';

  @override
  String onboardingSummaryWeightGoal(String current, String goal) {
    return '$current → $goal';
  }

  @override
  String get onboardingUnits => 'Jedinice';

  @override
  String get onboardingWaterAuto =>
      'Automatski: oko 35 ml po kilogramu telesne težine';

  @override
  String get onboardingWaterAutoNoWeight =>
      'Automatski: dobra početna vrednost dok ne uneseš težinu';

  @override
  String get onboardingWaterBody =>
      'Dobra hidratacija čini svaki trening boljim.';

  @override
  String get onboardingWaterCustom => 'Tvoj cilj';

  @override
  String onboardingWaterGlasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'oko $count čaša od 250 ml',
      few: 'oko $count čaše od 250 ml',
      one: 'oko $count čaša od 250 ml',
    );
    return '$_temp0';
  }

  @override
  String get onboardingWaterLess => 'Manje vode';

  @override
  String onboardingWaterLiters(String liters) {
    return '$liters l';
  }

  @override
  String get onboardingWaterMore => 'Više vode';

  @override
  String get onboardingWaterTitle => 'Tvoj dnevni cilj za vodu';

  @override
  String get onboardingWaterUseAuto => 'Automatski';

  @override
  String onboardingWeightInvalid(String min, String max) {
    return 'Unesi težinu između $min i $max';
  }

  @override
  String get onboardingWelcomeBody =>
      'Nekoliko brzih pitanja i tvoji treninzi, niz i ciljevi su spremni. Traje manje od minuta.';

  @override
  String get onboardingWelcomeGoals =>
      'Postavi ciljeve i prati kako ih dostižeš';

  @override
  String get onboardingWelcomeLater =>
      'Sve ovo možeš kasnije da promeniš u Podešavanjima.';

  @override
  String get onboardingWelcomeStreak => 'Gradi niz koji te vraća u teretanu';

  @override
  String get onboardingWelcomeTitle => 'Dobro došao u Gym Bro';

  @override
  String get onboardingWelcomeTrack => 'Beleži svaki trening i lični rekord';

  @override
  String overloadLast(String sets) {
    return 'Prošli put: $sets';
  }

  @override
  String overloadLastReps(String reps) {
    return 'Prošli put: $reps pon.';
  }

  @override
  String get overloadReasonAddRep => 'Ista težina, jedno ponavljanje više';

  @override
  String overloadReasonAddWeight(String increment) {
    return 'Sva ponavljanja prošli put → +$increment';
  }

  @override
  String get overloadReasonBodyweight =>
      'Jedno ponavljanje više nego prošli put';

  @override
  String overloadReasonDeload(int days) {
    return '$days dana pauze → lakše za početak (−10%)';
  }

  @override
  String overloadTry(String weight, int reps) {
    return 'Probaj $weight × $reps';
  }

  @override
  String overloadTryReps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Probaj $count ponavljanja',
      few: 'Probaj $count ponavljanja',
      one: 'Probaj $count ponavljanje',
    );
    return '$_temp0';
  }

  @override
  String get overloadUse => 'Primeni';

  @override
  String get overloadUseHint => 'Upisuje predlog';

  @override
  String get peopleAccept => 'Prihvati';

  @override
  String get peopleAddFriend => 'Dodaj prijatelja';

  @override
  String get peopleBio => 'Biografija';

  @override
  String get peopleBioHint => 'Reci nešto o svom treningu';

  @override
  String get peopleBioLess => 'manje';

  @override
  String get peopleBioMore => 'više';

  @override
  String get peopleBlock => 'Blokiraj';

  @override
  String get peopleBlockBody =>
      'Neće moći da pronađu tvoj profil, vide tvoje objave niti da ti pišu, a ni ti nećeš videti njihove. Praćenja i prijateljstvo između vas se uklanjaju. Neće dobiti obaveštenje.';

  @override
  String peopleBlockTitle(String username) {
    return 'Blokirati @$username?';
  }

  @override
  String peopleBlockedSnack(String username) {
    return '@$username je blokiran/a';
  }

  @override
  String get peopleBlockedStateBody =>
      'Odblokiraj da bi video/la profil i ponovo komunicirao/la.';

  @override
  String get peopleBlockedStateTitle => 'Blokirao/la si ovaj nalog';

  @override
  String get peopleBlockedUsers => 'Blokirani korisnici';

  @override
  String get peopleBlockedUsersEmpty => 'Nisi blokirao/la nikoga.';

  @override
  String get peopleBlockedUsersSubtitle => 'Osobe koje si blokirao/la';

  @override
  String peopleCancelFollowRequestTitle(String username) {
    return 'Otkazati zahtev za praćenje za @$username?';
  }

  @override
  String peopleCancelFriendRequestTitle(String name) {
    return 'Otkazati zahtev za prijateljstvo za $name?';
  }

  @override
  String get peopleCancelRequest => 'Otkaži zahtev';

  @override
  String get peopleCopyUsername => 'Kopiraj korisničko ime';

  @override
  String get peopleDecline => 'Odbij';

  @override
  String get peopleDiscard => 'Odbaci';

  @override
  String get peopleDiscardTitle => 'Odbaciti izmene?';

  @override
  String get peopleDiscoverable => 'Prikaži me u predlozima i u blizini';

  @override
  String get peopleDiscoverableHint =>
      'Ljudi i dalje mogu da te pronađu pretragom po imenu.';

  @override
  String get peopleDismiss => 'Odbaci';

  @override
  String peopleDistanceKm(int km) {
    return '~$km km';
  }

  @override
  String get peopleDistanceUnder1 => '< 1 km';

  @override
  String get peopleEditProfile => 'Izmeni profil';

  @override
  String get peopleEditTitle => 'Izmeni profil';

  @override
  String get peopleFollow => 'Zaprati';

  @override
  String get peopleFollowBack => 'Uzvrati praćenje';

  @override
  String peopleFollowRequestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zahteva za praćenje',
      few: '$count zahteva za praćenje',
      one: '$count zahtev za praćenje',
    );
    return '$_temp0';
  }

  @override
  String get peopleFollowRequestsTab => 'Zahtevi za praćenje';

  @override
  String get peopleFollowers => 'Pratioci';

  @override
  String peopleFollowersLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pratilaca',
      few: 'Pratioca',
      one: 'Pratilac',
    );
    return '$_temp0';
  }

  @override
  String get peopleFollowing => 'Pratiš';

  @override
  String peopleFriendRequestFrom(String name) {
    return '$name ti je poslao/la zahtev za prijateljstvo';
  }

  @override
  String get peopleFriendRequestSent => 'Zahtev poslat';

  @override
  String peopleFriendRequestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zahteva za prijateljstvo',
      few: '$count zahteva za prijateljstvo',
      one: '$count zahtev za prijateljstvo',
    );
    return '$_temp0';
  }

  @override
  String get peopleFriendRequestsTab => 'Zahtevi za prijateljstvo';

  @override
  String get peopleFriends => 'Prijatelji';

  @override
  String peopleFriendsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prijatelja',
      few: 'Prijatelja',
      one: 'Prijatelj',
    );
    return '$_temp0';
  }

  @override
  String get peopleGoPublicBody =>
      'Svako će moći da vidi tvoje objave i liste pratilaca, a svi zahtevi za praćenje na čekanju biće prihvaćeni.';

  @override
  String get peopleGoPublicConfirm => 'Prebaci na javni';

  @override
  String get peopleGoPublicTitle => 'Prebaciti na javni nalog?';

  @override
  String get peopleInterestBodybuilding => 'Bodibilding';

  @override
  String get peopleInterestBoxing => 'Boks';

  @override
  String get peopleInterestCalisthenics => 'Kalistenika';

  @override
  String get peopleInterestClimbing => 'Penjanje';

  @override
  String get peopleInterestCrossfit => 'CrossFit';

  @override
  String get peopleInterestCycling => 'Biciklizam';

  @override
  String get peopleInterestHiit => 'HIIT';

  @override
  String get peopleInterestHiking => 'Planinarenje';

  @override
  String get peopleInterestMealPrep => 'Priprema obroka';

  @override
  String get peopleInterestMobility => 'Mobilnost';

  @override
  String get peopleInterestNutrition => 'Ishrana';

  @override
  String get peopleInterestOlympicLifting => 'Olimpijsko dizanje';

  @override
  String get peopleInterestPilates => 'Pilates';

  @override
  String get peopleInterestPowerlifting => 'Powerlifting';

  @override
  String peopleInterestRemove(String interest) {
    return 'Ukloni $interest';
  }

  @override
  String get peopleInterestRunning => 'Trčanje';

  @override
  String get peopleInterestStrongman => 'Strongman';

  @override
  String get peopleInterestSwimming => 'Plivanje';

  @override
  String get peopleInterestYoga => 'Joga';

  @override
  String get peopleInterests => 'Interesovanja';

  @override
  String get peopleInterestsHint => 'Dodaj interesovanje';

  @override
  String peopleInterestsMax(int max) {
    return 'Najviše $max interesovanja';
  }

  @override
  String get peopleKeep => 'Zadrži';

  @override
  String get peopleListEmptyFollowers => 'Još nema pratilaca';

  @override
  String get peopleListEmptyFollowing => 'Još ne prati nikoga';

  @override
  String get peopleListEmptyFriends => 'Još nema prijatelja';

  @override
  String get peopleListEmptyMutual => 'Nema zajedničkih prijatelja';

  @override
  String get peopleLocationDenied =>
      'Dozvola za lokaciju je isključena. Možeš je uključiti u podešavanjima telefona.';

  @override
  String get peopleLocationFailed =>
      'Nije moguće odrediti lokaciju. Pokušaj ponovo.';

  @override
  String get peopleLocationOff => 'Ne deliš lokaciju';

  @override
  String get peopleLocationOn => 'Deliš približnu lokaciju (oko 1 km)';

  @override
  String peopleLocationOnUpdated(String when) {
    return 'Deliš približnu lokaciju · ažurirano $when';
  }

  @override
  String get peopleLocationSection => 'Deljenje lokacije';

  @override
  String get peopleLocationServiceOff =>
      'Uključi lokacijske usluge da bi pronašao/la osobe u blizini.';

  @override
  String get peopleLocationStop => 'Prestani da deliš';

  @override
  String get peopleLocationStopped => 'Deljenje lokacije zaustavljeno';

  @override
  String get peopleLocationUpdate => 'Ažuriraj sada';

  @override
  String get peopleLocationUpdated => 'Lokacija ažurirana';

  @override
  String get peopleLocked => 'Privatno';

  @override
  String get peopleMessage => 'Poruka';

  @override
  String get peopleMessageRequestHint => 'Tvoja poruka će stići kao zahtev';

  @override
  String get peopleMoreOptions => 'Još opcija';

  @override
  String get peopleMoreSuggestions => 'Još predloga';

  @override
  String get peopleMutual => 'Zajednički';

  @override
  String peopleMutualFriendsMore(int count, String a, String b) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prijatelj/ica sa: $a, $b i još $count osoba',
      few: 'Prijatelj/ica sa: $a, $b i još $count osobe',
      one: 'Prijatelj/ica sa: $a, $b i još $count osobom',
    );
    return '$_temp0';
  }

  @override
  String peopleMutualFriendsOne(String a) {
    return 'Prijatelj/ica sa: $a';
  }

  @override
  String peopleMutualFriendsTwo(String a, String b) {
    return 'Prijatelj/ica sa: $a i $b';
  }

  @override
  String peopleNearbyEmpty(int km) {
    return 'Još nema nikoga u krugu od $km km.';
  }

  @override
  String get peopleNearbyPrivacyBody =>
      'Tvoju lokaciju čuvamo zaokruženu na oko 1 km i koristimo je samo za prikaz udaljenosti. Tvoja tačna lokacija se nikome ne prikazuje.';

  @override
  String get peopleNearbyPrivacyTitle => 'Pogledaj ko trenira u tvojoj blizini';

  @override
  String get peopleNearbyTitle => 'U blizini';

  @override
  String get peopleNoFollowRequests => 'Nema zahteva za praćenje';

  @override
  String get peopleNoFollowRequestsHint =>
      'Kada je tvoj nalog privatan, ovde se pojavljuju osobe koje žele da te prate.';

  @override
  String get peopleNoFriendRequests => 'Nema zahteva za prijateljstvo';

  @override
  String peopleNoMatches(String query) {
    return 'Niko ne odgovara pretrazi „$query“';
  }

  @override
  String get peopleNoPosts => 'Još nema objava';

  @override
  String get peopleNoSentRequests => 'Nema poslatih zahteva na čekanju';

  @override
  String get peopleNoSuggestions =>
      'Trenutno nema predloga. Prijavi se u teretani ili dodaj interesovanja na profil za bolje predloge.';

  @override
  String get peopleNonFollowerMessages => 'Poruke od osoba koje te ne prate';

  @override
  String get peopleNonFollowerMessagesOff =>
      'Samo pratioci koje si odobrio/la mogu da ti pišu.';

  @override
  String get peopleNonFollowerMessagesPrivate =>
      'Osobe koje nisi odobrio/la kao pratioce mogu da ti pošalju zahtev za poruku.';

  @override
  String get peopleNonFollowerMessagesPublic =>
      'Osobe koje te ne prate mogu direktno da ti pišu.';

  @override
  String get peoplePosts => 'Objave';

  @override
  String peoplePostsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Objava',
      few: 'Objave',
      one: 'Objava',
    );
    return '$_temp0';
  }

  @override
  String get peoplePrivacy => 'Privatnost';

  @override
  String get peoplePrivacySubtitle =>
      'Privatni nalog, poruke, status aktivnosti';

  @override
  String get peoplePrivateAccount => 'Privatni nalog';

  @override
  String get peoplePrivateAccountHint =>
      'Samo osobe koje odobriš vide tvoje fotografije, snimke i liste pratilaca. Svako i dalje može da te pronađe i vidi tvoje komentare i reakcije.';

  @override
  String get peoplePrivateBody =>
      'Zaprati da bi video/la fotografije i snimke.';

  @override
  String get peoplePrivateRequestedBody =>
      'Zahtev za praćenje čeka odobrenje. Videćeš fotografije i snimke kada ga prihvate.';

  @override
  String get peoplePrivateTitle => 'Ovaj nalog je privatan';

  @override
  String get peopleProfileUnavailable => 'Ovaj profil nije dostupan.';

  @override
  String peopleRadiusKm(int km) {
    return '$km km';
  }

  @override
  String get peopleReasonFollowsYou => 'Prati te';

  @override
  String peopleReasonInterests(String interests) {
    return 'Takođe voli: $interests';
  }

  @override
  String peopleReasonMutual(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zajedničkih prijatelja',
      few: '$count zajednička prijatelja',
      one: '$count zajednički prijatelj',
    );
    return '$_temp0';
  }

  @override
  String peopleReasonNearby(int km) {
    return '~$km km udaljenosti';
  }

  @override
  String get peopleReasonNearbyUnder1 => 'Manje od 1 km';

  @override
  String peopleReasonSameClass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zajedničkih časova',
      few: '$count zajednička časa',
      one: 'Zajednički čas',
    );
    return '$_temp0';
  }

  @override
  String peopleReasonSameGym(String gym) {
    return 'Ide u $gym';
  }

  @override
  String get peopleReasonSameTime => 'Trenira u isto vreme';

  @override
  String get peopleRemove => 'Ukloni';

  @override
  String get peopleRemoveFollower => 'Ukloni pratioca';

  @override
  String get peopleRemoveFollowerBody =>
      'Neće dobiti obaveštenje da si ih uklonio/la.';

  @override
  String peopleRemoveFollowerTitle(String username) {
    return 'Ukloniti @$username iz pratilaca?';
  }

  @override
  String get peopleRemoveFriend => 'Ukloni prijatelja';

  @override
  String get peopleRemoveFriendBody =>
      'I dalje ćete pratiti jedno drugo osim ako ne prestaneš da pratiš.';

  @override
  String peopleRemoveFriendTitle(String name) {
    return 'Ukloniti $name iz prijatelja?';
  }

  @override
  String get peopleReport => 'Prijavi';

  @override
  String get peopleReportDetails => 'Detalji (opciono)';

  @override
  String get peopleReportReasonHarassment => 'Uznemiravanje ili maltretiranje';

  @override
  String get peopleReportReasonImpersonation => 'Predstavlja se kao neko drugi';

  @override
  String get peopleReportReasonInappropriate => 'Neprikladan sadržaj';

  @override
  String get peopleReportReasonOther => 'Nešto drugo';

  @override
  String get peopleReportReasonSpam => 'Neželjeni sadržaj';

  @override
  String get peopleReportSend => 'Pošalji prijavu';

  @override
  String get peopleReportSent => 'Hvala. Naš tim će pregledati prijavu.';

  @override
  String peopleReportTitle(String username) {
    return 'Prijavi @$username';
  }

  @override
  String get peopleReportWhy => 'Zašto prijavljuješ ovaj nalog?';

  @override
  String get peopleRequested => 'Zatraženo';

  @override
  String get peopleRequestsSubtitle => 'Zahtevi za praćenje i prijateljstvo';

  @override
  String get peopleRequestsTitle => 'Zahtevi';

  @override
  String get peopleRespond => 'Odgovori';

  @override
  String get peopleSaved => 'Profil sačuvan';

  @override
  String get peopleSearchHint => 'Pretraži po imenu ili korisničkom imenu';

  @override
  String get peopleSearchInList => 'Pretraga';

  @override
  String get peopleSentTab => 'Poslato';

  @override
  String get peopleSettingSaved => 'Sačuvano';

  @override
  String get peopleShare => 'Podeli';

  @override
  String get peopleShareLocation => 'Podeli moju lokaciju';

  @override
  String get peopleShowActivity => 'Prikaži status aktivnosti';

  @override
  String get peopleShowActivityHint =>
      'Osobe sa kojima si povezan/a vide kada si poslednji put bio/la aktivan/na.';

  @override
  String get peopleSuggestionsTitle => 'Osobe koje možda poznaješ';

  @override
  String peopleTrainsAt(String gyms) {
    return 'Trenira u: $gyms';
  }

  @override
  String get peopleUnblock => 'Odblokiraj';

  @override
  String peopleUnblockedSnack(String username) {
    return '@$username je odblokiran/a';
  }

  @override
  String get peopleUnfollow => 'Prestani da pratiš';

  @override
  String get peopleUnfollowPrivateBody =>
      'Ovaj nalog je privatan. Moraćeš ponovo da pošalješ zahtev da bi video/la fotografije i snimke.';

  @override
  String peopleUnfollowTitle(String username) {
    return 'Prestati da pratiš @$username?';
  }

  @override
  String get peopleUsernameCopied => 'Korisničko ime kopirano';

  @override
  String get peopleUsernameInvalid =>
      '3–30 slova, brojeva, tačaka ili donjih crta';

  @override
  String get peopleUsernameTaken => 'To korisničko ime je zauzeto';

  @override
  String get peopleViewProfile => 'Pogledaj profil';

  @override
  String get planAddFood => 'Dodaj hranu';

  @override
  String get planCalendarDone => 'Urađeno';

  @override
  String planCalendarMealSemantics(String title) {
    return 'Obrok: $title';
  }

  @override
  String get planCalendarPlanned => 'Planirano';

  @override
  String get planCalendarSkipped => 'Preskočeno';

  @override
  String planCalendarWorkoutSemantics(String title) {
    return 'Trening: $title';
  }

  @override
  String get planConfirm => 'Potvrdi kako je planirano';

  @override
  String get planConfirmedMeal => 'Obrok upisan kako je planiran';

  @override
  String get planConfirmedWorkout => 'Trening upisan kako je planiran';

  @override
  String get planDeletedMealPlan =>
      'Ovaj plan ishrane je obrisan. Ono što si planirao/la i zabeležio/la ostaje ovde.';

  @override
  String get planDeletedRoutine =>
      'Ova rutina je obrisana. Ono što si planirao/la i zabeležio/la ostaje ovde.';

  @override
  String get planEditDate => 'Datum';

  @override
  String get planEditDuration => 'Trajanje';

  @override
  String get planEditMealTitle => 'Izmeni planirani obrok';

  @override
  String get planEditNote => 'Napomena';

  @override
  String get planEditTime => 'Početak';

  @override
  String get planEditTraining => 'Trening';

  @override
  String get planEditWorkoutTitle => 'Izmeni planirani trening';

  @override
  String get planEditedBadge => 'Izmenjeno';

  @override
  String get planEndedSource =>
      'Ovaj upis je završen. Ono što si planirao/la i zabeležio/la ostaje ovde.';

  @override
  String get planEnrolAssignMember => 'Dodeli članu';

  @override
  String planEnrolAssignedBy(String name) {
    return 'Dodelio: $name';
  }

  @override
  String get planEnrolClearEnd => 'Ukloni datum završetka';

  @override
  String planEnrolDialogTitle(String name) {
    return 'Započni $name';
  }

  @override
  String get planEnrolEndDate => 'Završava se';

  @override
  String get planEnrolLeave => 'Napusti';

  @override
  String get planEnrolLeavePlanBody =>
      'Predstojeći planirani obroci nestaju iz rasporeda. Prošli, i sve što si zabeležio/la, ostaju uz napomenu da si napustio/la plan.';

  @override
  String get planEnrolLeaveRoutineBody =>
      'Predstojeći planirani treninzi nestaju iz rasporeda. Prošli, i sve što si zabeležio/la, ostaju uz napomenu da si napustio/la plan.';

  @override
  String planEnrolLeaveTitle(String name) {
    return 'Napustiti $name?';
  }

  @override
  String planEnrolLeft(String name) {
    return 'Napustio si $name';
  }

  @override
  String get planEnrolManage => 'Podesi';

  @override
  String planEnrolManageTitle(String name) {
    return 'Podesi $name';
  }

  @override
  String get planEnrolMealHint =>
      'Obroci svakog dana idu u tvoj raspored u uobičajeno vreme.';

  @override
  String get planEnrolNoCalendar => 'Bez fiksnih dana, pa nije u rasporedu';

  @override
  String get planEnrolNoEnd => 'Bez datuma završetka';

  @override
  String get planEnrolNote => 'Napomena (opciono)';

  @override
  String get planEnrolOpenSchedule => 'Raspored';

  @override
  String get planEnrolRoutineHint =>
      'Treninzi idu u tvoj raspored u svoje dane, u vreme koje izabereš.';

  @override
  String planEnrolSince(String date) {
    return 'Od $date';
  }

  @override
  String get planEnrolStart => 'Započni';

  @override
  String get planEnrolStartDate => 'Počinje';

  @override
  String get planEnrolStartPlan => 'Započni ovaj plan ishrane';

  @override
  String get planEnrolStartRoutine => 'Započni ovaj program';

  @override
  String planEnrolStarted(String name) {
    return 'Započeo si $name';
  }

  @override
  String planEnrolUntil(String date) {
    return 'do $date';
  }

  @override
  String get planEnrolUpdated => 'Sačuvano';

  @override
  String get planEnrolWildcardHint =>
      'Ovaj program nema fiksne dane, pa se ništa ne dodaje u tvoj raspored — izaberi neki od njegovih treninga kad god vežbaš.';

  @override
  String get planEnrolWorkoutTime => 'Vreme treninga';

  @override
  String planEnrolWorkoutsAt(String time) {
    return 'Treninzi u $time';
  }

  @override
  String get planEnrolledPlan => 'Pratiš ovaj plan ishrane';

  @override
  String get planEnrolledRoutine => 'Pratiš ovaj program';

  @override
  String get planExercises => 'Vežbe';

  @override
  String planLeftMealPlan(String date) {
    return 'Napustio/la si ovaj plan ishrane $date. Ono što si planirao/la i zabeležio/la do tada ostaje ovde.';
  }

  @override
  String planLeftRoutine(String date) {
    return 'Napustio/la si ovu rutinu $date. Ono što si planirao/la i zabeležio/la do tada ostaje ovde.';
  }

  @override
  String get planLinkDayPlan => 'Dnevni plan';

  @override
  String get planLinkMealPlan => 'Plan ishrane';

  @override
  String get planLinkRoutine => 'Rutina';

  @override
  String get planLinkWorkout => 'Trening';

  @override
  String get planLogDifferently => 'Upiši drugačije';

  @override
  String get planLogMeal => 'Upiši obrok';

  @override
  String planLogMealHint(String slot) {
    return '$slot · dodaj namirnicu ili recept';
  }

  @override
  String get planLogWorkout => 'Upiši trening';

  @override
  String get planLogWorkoutHint => 'Vežbe, serije i težine';

  @override
  String get planLoggedItems => 'Upisano';

  @override
  String get planMealFallback => 'Obrok';

  @override
  String planMealItemsKcal(int count, int kcal) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count namirnica',
      few: '$count namirnice',
      one: '1 namirnica',
    );
    return '$_temp0 · $kcal kcal';
  }

  @override
  String get planNoExercises => 'Ovaj trening nema vežbi.';

  @override
  String get planNoItems => 'Za ovaj obrok ništa nije planirano.';

  @override
  String get planOpenDiary => 'Otvori dnevnik ishrane';

  @override
  String get planOpenWorkout => 'Otvori trening';

  @override
  String get planPlannedItems => 'Planirano';

  @override
  String planRemovedMealPlan(String date) {
    return 'Uklonjen/a si sa ovog plana ishrane $date. Ono što si planirao/la i zabeležio/la do tada ostaje ovde.';
  }

  @override
  String planRemovedRoutine(String date) {
    return 'Uklonjen/a si sa ove rutine $date. Ono što si planirao/la i zabeležio/la do tada ostaje ovde.';
  }

  @override
  String get planRestoredSnack => 'Vraćeno u plan';

  @override
  String get planScheduleEmptyDay =>
      'Ništa za ovaj dan. Dodirni sat da upišeš trening ili obrok.';

  @override
  String get planSkip => 'Preskoči';

  @override
  String get planSkippedSnack => 'Preskočeno';

  @override
  String planSlotLabel(String time) {
    return '$time, upiši trening ili obrok';
  }

  @override
  String get planTotal => 'Ukupno';

  @override
  String get planUnskip => 'Vrati u plan';

  @override
  String get planWorkoutFallback => 'Trening';

  @override
  String get polishEmptyChallengesAction => 'Pregledaj izazove';

  @override
  String get polishEmptyChallengesJoinTitle =>
      'Trenutno nema izazova za pridruživanje';

  @override
  String get polishEmptyChallengesTitle => 'Još nema izazova';

  @override
  String get polishEmptyNotificationsBody =>
      'Ovde stižu lajkovi, komentari, praćenja i novosti o časovima.';

  @override
  String get polishEmptyWorkoutsAction => 'Započni prvi trening';

  @override
  String get polishEmptyWorkoutsBody => 'Zabeleži trening i pojaviće se ovde.';

  @override
  String get polishEmptyWorkoutsTitle => 'Još nema treninga';

  @override
  String get polishFeedFindPeople => 'Pronađi ljude za praćenje';

  @override
  String get polishFindPeople => 'Pronađi ljude';

  @override
  String polishFindPeopleRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pronađi ljude, $count zahteva',
      few: 'Pronađi ljude, $count zahteva',
      one: 'Pronađi ljude, $count zahtev',
    );
    return '$_temp0';
  }

  @override
  String get polishSeeAll => 'Prikaži sve';

  @override
  String get polishStartChat => 'Započni razgovor';

  @override
  String get polishTabTrain => 'Trening';

  @override
  String get polishTrainChallengesSubtitle =>
      'Takmiči se sa prijateljima i teretanom';

  @override
  String get polishTrainExercisesSubtitle => 'Biblioteka vežbi sa uputstvima';

  @override
  String get polishTrainHeroBody =>
      'Prati plan treninga ili zabeleži slobodan trening.';

  @override
  String get polishTrainHeroTitle => 'Spreman za trening?';

  @override
  String get polishTrainLast7Days => 'Poslednjih 7 dana';

  @override
  String get polishTrainPlanTrack => 'Planiraj i prati';

  @override
  String get polishTrainProgress => 'Napredak i rekordi';

  @override
  String get polishTrainProgressSubtitle => 'Dizanja, rekordi i mere tela';

  @override
  String get polishTrainRecent => 'Nedavni treninzi';

  @override
  String get polishTrainRoutinesSubtitle => 'Tvoje rutine i planovi';

  @override
  String get polishTrainStatMinutes => 'Minuti';

  @override
  String get polishTrainStatSets => 'Serije';

  @override
  String get polishTrainStatWorkouts => 'Treninzi';

  @override
  String get postShareAction => 'Podeli kao objavu';

  @override
  String postShareBestReps(int reps) {
    return 'najbolje $reps ponavljanja';
  }

  @override
  String postShareBestSet(String weight, int reps) {
    return 'najbolje $weight × $reps';
  }

  @override
  String get postShareCaptionHint => 'Napiši nešto o tome…';

  @override
  String postShareDaysPlanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count isplaniranih dana',
      few: '$count isplanirana dana',
      one: '1 isplaniran dan',
    );
    return '$_temp0';
  }

  @override
  String postShareExercises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vežbi',
      few: '$count vežbe',
      one: '1 vežba',
    );
    return '$_temp0';
  }

  @override
  String get postShareFutureBlocked => 'Ovo možeš da podeliš kada se desi';

  @override
  String postShareMinutes(int count) {
    return '$count min';
  }

  @override
  String postShareMoreItems(int count) {
    return '+$count još';
  }

  @override
  String postSharePer100(String unit) {
    return 'na 100 $unit';
  }

  @override
  String get postSharePerDay => 'dnevno';

  @override
  String get postSharePerServing => 'po porciji';

  @override
  String get postSharePosted => 'Podeljeno na tvom feedu';

  @override
  String get postShareRemove => 'Ne deli ovo';

  @override
  String postShareServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porcija',
      few: '$count porcije',
      one: '1 porcija',
    );
    return '$_temp0';
  }

  @override
  String postShareSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serija',
      few: '$count serije',
      one: '1 serija',
    );
    return '$_temp0';
  }

  @override
  String get postShareShareAction => 'Podeli';

  @override
  String get postShareSharing => 'Deliš';

  @override
  String get postShareSourceUnavailable => 'Ovo više nije dostupno';

  @override
  String get postShareTypeDailyMealPlan => 'Dnevni plan';

  @override
  String get postShareTypeExercise => 'Vežba';

  @override
  String get postShareTypeFoodItem => 'Namirnica';

  @override
  String get postShareTypeGeneric => 'Objava';

  @override
  String get postShareTypeMeal => 'Obrok';

  @override
  String get postShareTypeMealPlan => 'Program ishrane';

  @override
  String get postShareTypeRecipe => 'Recept';

  @override
  String get postShareTypeRoutine => 'Program treninga';

  @override
  String get postShareTypeTraining => 'Trening';

  @override
  String get postShareTypeWorkout => 'Trening';

  @override
  String postShareWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nedelja',
      few: '$count nedelje',
      one: '1 nedelja',
    );
    return '$_temp0';
  }

  @override
  String get postShareWorkoutFinished => 'Trening je završen';

  @override
  String get postShareWorkoutLogged => 'Trening je upisan';

  @override
  String postShareWorkouts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '1 trening',
    );
    return '$_temp0';
  }

  @override
  String get postingDiscard => 'Odbaci';

  @override
  String get postingDone => 'Objavljeno';

  @override
  String get postingFailed => 'Objava nije uspela.';

  @override
  String get postingInProgress => 'Objavljivanje…';

  @override
  String postingProgressLabel(int percent) {
    return 'Objavljivanje, $percent% gotovo';
  }

  @override
  String get postingRetry => 'Pokušaj ponovo';

  @override
  String get postsAdvancedSettings => 'Napredna podešavanja';

  @override
  String get postsAllPosts => 'Sve objave';

  @override
  String get postsCollectionEmpty => 'U ovoj kolekciji još nema objava';

  @override
  String get postsCollectionName => 'Naziv kolekcije';

  @override
  String get postsCommentingIsOff => 'Komentarisanje je isključeno.';

  @override
  String get postsCommentingOffToast => 'Komentarisanje je isključeno';

  @override
  String get postsCommentingOnToast => 'Komentarisanje je uključeno';

  @override
  String get postsCreate => 'Napravi';

  @override
  String get postsDeleteCollection => 'Obriši kolekciju';

  @override
  String get postsDeleteCollectionBody =>
      'Njene objave ostaju u Svim objavama.';

  @override
  String postsDeleteCollectionTitle(String name) {
    return 'Obrisati „$name“?';
  }

  @override
  String get postsGridView => 'Prikaz mreže';

  @override
  String get postsHashtagEmpty => 'Još nema objava sa ovim heštegom';

  @override
  String get postsHideLikeCount => 'Sakrij broj reakcija';

  @override
  String get postsHideLikeCountHint =>
      'Samo ti ćeš videti koliko ljudi je reagovalo na ovu objavu.';

  @override
  String get postsLikeCountHiddenToast => 'Broj reakcija je sakriven';

  @override
  String get postsLikeCountShownToast => 'Broj reakcija je ponovo vidljiv';

  @override
  String get postsLikedByOthers => 'Sviđa se drugima';

  @override
  String get postsLikedTitle => 'Tvoje reakcije';

  @override
  String get postsListView => 'Prikaz liste';

  @override
  String get postsLocationClear => 'Obriši lokaciju';

  @override
  String get postsLocationHint => 'Dodaj lokaciju';

  @override
  String get postsLocationLabel => 'Lokacija';

  @override
  String get postsMute => 'Isključi zvuk';

  @override
  String get postsNewCollection => 'Nova kolekcija';

  @override
  String get postsNoLikedBody => 'Objave na koje reaguješ pojaviće se ovde.';

  @override
  String get postsNoLikedTitle => 'Još nema reakcija';

  @override
  String get postsNoReelsBody =>
      'Ovde se pojavljuju video snimci koje ljudi dele.';

  @override
  String get postsNoReelsTitle => 'Još nema rilsova';

  @override
  String get postsNoSavedBody =>
      'Dodirni obeleživač na objavi da je sačuvaš ovde.';

  @override
  String get postsNoSavedTitle => 'Još ništa nije sačuvano';

  @override
  String get postsPinLimit =>
      'Možeš zakačiti najviše 3 objave. Prvo otkači jednu.';

  @override
  String get postsPinToProfile => 'Zakači na profil';

  @override
  String get postsPinned => 'Zakačeno';

  @override
  String get postsPinnedToast => 'Zakačeno na tvoj profil';

  @override
  String postsPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objava',
      few: '$count objave',
      one: '$count objava',
      zero: 'Nema objava',
    );
    return '$_temp0';
  }

  @override
  String get postsReactionsAllHidden => 'Sve';

  @override
  String get postsReels => 'Rilsovi';

  @override
  String postsRemovedFrom(String name) {
    return 'Uklonjeno iz: $name';
  }

  @override
  String get postsRemovedFromSaved => 'Uklonjeno iz sačuvanih';

  @override
  String get postsRenameCollection => 'Preimenuj kolekciju';

  @override
  String get postsSave => 'Sačuvaj';

  @override
  String get postsSaveToCollection => 'Sačuvaj u kolekciju';

  @override
  String get postsSavedOnlyYou => 'Samo ti vidiš šta si sačuvao/la.';

  @override
  String get postsSavedTitle => 'Sačuvano';

  @override
  String postsSavedTo(String name) {
    return 'Sačuvano u: $name';
  }

  @override
  String get postsSavedToast => 'Sačuvano';

  @override
  String get postsShowLikeCount => 'Prikaži broj reakcija';

  @override
  String get postsTabRecent => 'Najnovije';

  @override
  String get postsTabTop => 'Najbolje';

  @override
  String get postsTurnOffCommenting => 'Isključi komentarisanje';

  @override
  String get postsTurnOffCommentingHint =>
      'Niko ne može da komentariše. Postojeći komentari ostaju vidljivi.';

  @override
  String get postsTurnOnCommenting => 'Uključi komentarisanje';

  @override
  String get postsUnmute => 'Uključi zvuk';

  @override
  String get postsUnpin => 'Otkači sa profila';

  @override
  String get postsUnpinnedToast => 'Otkačeno';

  @override
  String get postsUnsave => 'Ukloni iz sačuvanih';

  @override
  String get postsVideoUnavailable => 'Ovaj video ne može da se pusti';

  @override
  String get profileExtrasAddCloseFriend => 'Dodaj u bliske prijatelje';

  @override
  String get profileExtrasClearAll => 'Obriši sve';

  @override
  String profileExtrasCloseFriendAdded(String username) {
    return '@$username je dodat u bliske prijatelje';
  }

  @override
  String profileExtrasCloseFriendRemoved(String username) {
    return '@$username je uklonjen iz bliskih prijatelja';
  }

  @override
  String get profileExtrasCloseFriends => 'Bliski prijatelji';

  @override
  String get profileExtrasCloseFriendsSubtitle =>
      'Ko vidi tvoje priče i beleške za bliske prijatelje';

  @override
  String get profileExtrasDone => 'Gotovo';

  @override
  String profileExtrasHashtagPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objava',
      few: '$count objave',
      one: '$count objava',
    );
    return '$_temp0';
  }

  @override
  String get profileExtrasMuteBody =>
      'Neće saznati da si ga utišao. Njegove objave i priče i dalje ćeš videti na njegovom profilu.';

  @override
  String get profileExtrasMuteMenu => 'Utišaj';

  @override
  String get profileExtrasMutePosts => 'Objave';

  @override
  String get profileExtrasMuteStories => 'Priče';

  @override
  String profileExtrasMuteTitle(String username) {
    return 'Utišaj @$username';
  }

  @override
  String get profileExtrasMutedAccounts => 'Utišani nalozi';

  @override
  String get profileExtrasMutedAccountsSubtitle =>
      'Ljudi čije si objave ili priče utišao';

  @override
  String get profileExtrasMutedBoth => 'Utišane objave i priče';

  @override
  String get profileExtrasMutedEmpty => 'Nikoga nisi utišao';

  @override
  String get profileExtrasMutedEmptyBody =>
      'Utišaj nekoga sa njegovog profila da više ne vidiš njegove objave ili priče, bez otpraćivanja. Neće saznati.';

  @override
  String get profileExtrasMutedMenu => 'Utišano';

  @override
  String get profileExtrasMutedPosts => 'Utišane objave';

  @override
  String get profileExtrasMutedStories => 'Utišane priče';

  @override
  String get profileExtrasQrCameraUnavailable => 'Kamera nije dostupna.';

  @override
  String get profileExtrasQrCopyLink => 'Kopiraj link';

  @override
  String get profileExtrasQrHint =>
      'Prijatelji mogu da skeniraju ovaj kod u aplikaciji Gym Bro i otvore tvoj profil.';

  @override
  String get profileExtrasQrLinkCopied => 'Link je kopiran';

  @override
  String get profileExtrasQrNotAProfile => 'To nije kod Gym Bro profila';

  @override
  String profileExtrasQrNotFound(String username) {
    return 'Nije pronađen @$username';
  }

  @override
  String get profileExtrasQrScan => 'Skeniraj QR kod';

  @override
  String profileExtrasQrSemantics(String username) {
    return 'QR kod za @$username';
  }

  @override
  String get profileExtrasQrSubtitle =>
      'Neka te prijatelji pronađu skeniranjem';

  @override
  String get profileExtrasQrTitle => 'QR kod';

  @override
  String get profileExtrasRecentSearches => 'Nedavno';

  @override
  String get profileExtrasRemoveCloseFriend => 'Ukloni iz bliskih prijatelja';

  @override
  String get profileExtrasRemoveRecent => 'Ukloni';

  @override
  String get profileExtrasSaved => 'Sačuvano';

  @override
  String get profileExtrasSavedSubtitle =>
      'Objave koje si sačuvao i tvoje kolekcije';

  @override
  String get profileExtrasUnmute => 'Ukloni utišavanje';

  @override
  String profileExtrasUnmutedSnack(String username) {
    return 'Više nije utišan @$username';
  }

  @override
  String get profileExtrasWebsite => 'Veb sajt';

  @override
  String get profileExtrasWebsiteHint => 'tvojsajt.com';

  @override
  String get profileExtrasWebsiteInvalid =>
      'Unesi veb adresu, npr. tvojsajt.com';

  @override
  String get profileExtrasYourActivity => 'Tvoja aktivnost';

  @override
  String get profileExtrasYourActivitySubtitle =>
      'Objave koje su ti se svidele ili na koje si reagovao';

  @override
  String get reactionAngry => 'Ljuto';

  @override
  String get reactionCelebrate => 'Slavlje';

  @override
  String get reactionClap => 'Aplauz';

  @override
  String reactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reakcija',
      few: '$count reakcije',
      one: '1 reakcija',
    );
    return '$_temp0';
  }

  @override
  String get reactionFire => 'Vatra';

  @override
  String get reactionHaha => 'Haha';

  @override
  String get reactionLike => 'Sviđa mi se';

  @override
  String get reactionLove => 'Volim';

  @override
  String get reactionPickerHint => 'Zadržite za izbor reakcije';

  @override
  String get reactionSad => 'Tužno';

  @override
  String get reactionStrong => 'Snaga';

  @override
  String get reactionWow => 'Vau';

  @override
  String get rolesBecameTrainer =>
      'Sada ste trener. Trenerski alati su na početnoj.';

  @override
  String get rolesBecomeTrainerBody =>
      'Dobićete trenerske alate u početnom meniju: časove, rasporede i klijente. Da biste bili navedeni kao trener u teretani, vlasnik vas poziva, a vi prihvatate.';

  @override
  String get rolesBecomeTrainerConfirm => 'Postani trener';

  @override
  String get rolesBecomeTrainerTitle => 'Postati trener?';

  @override
  String get rolesFormApply => 'Pošalji na proveru';

  @override
  String get rolesFormBio => 'O nama';

  @override
  String get rolesFormDeleteMessage =>
      'Ovo trajno briše biznis sa članovima, članarinama, fakturama, proizvodima, timom i objavama.';

  @override
  String get rolesFormGymHint => 'Članarine, časovi, prijave';

  @override
  String get rolesFormIntro =>
      'Predstavite svoju teretanu ili prodavnicu. Naš tim proverava svaki novi biznis pre nego što postane vidljiv; profil možete dovršiti u međuvremenu.';

  @override
  String get rolesFormPhone => 'Telefon';

  @override
  String get rolesFormPickSide => 'Izaberite teretanu, prodavnicu ili oboje';

  @override
  String get rolesFormShopHint => 'Proizvodi i porudžbine';

  @override
  String get rolesFormSides => 'Šta je';

  @override
  String get rolesFormSidesHint =>
      'Biznis može biti oboje. Bilo koje možete uključiti ili isključiti kasnije.';

  @override
  String get rolesFormSubmittedBody =>
      'Javićemo vam kada bude odobreno. Do tada ga možete naći u odeljku Moje teretane i prodavnice i nastaviti da uređujete profil.';

  @override
  String get rolesFormSubmittedTitle => 'Poslato na proveru';

  @override
  String get rolesFormWebsite => 'Veb-sajt';

  @override
  String get rolesFormWebsiteInvalid => 'Počnite sa http:// ili https://';

  @override
  String get rolesHubBuyMembershipSubtitle => 'Učlanite se ili produžite';

  @override
  String get rolesHubFindSubtitle => 'Pretraga po nazivu ili mestu';

  @override
  String get rolesHubMyGyms => 'Moje teretane';

  @override
  String get rolesInviteAccept => 'Prihvati';

  @override
  String get rolesInviteDecline => 'Odbij';

  @override
  String rolesInviteToJoin(String business, String role) {
    return '$business vas poziva da se pridružite kao $role.';
  }

  @override
  String rolesInvitedAs(String role) {
    return 'Pozvan · $role';
  }

  @override
  String rolesInvitesAs(String role) {
    return 'Pridružite se kao: $role';
  }

  @override
  String get rolesInvitesDeclined => 'Poziv je odbijen';

  @override
  String get rolesInvitesEmpty => 'Nema otvorenih poziva';

  @override
  String rolesInvitesFrom(String name, String role) {
    return '$name vas poziva da se pridružite kao: $role';
  }

  @override
  String rolesInvitesJoined(String business) {
    return 'Pridružili ste se: $business';
  }

  @override
  String get rolesInvitesTitle => 'Pozivi u tim';

  @override
  String get rolesInvitesTrainerNote =>
      'Prihvatanjem uključujete trenerske alate i bićete navedeni kao trener tamo.';

  @override
  String get rolesKindGym => 'Teretana';

  @override
  String get rolesKindGymAndShop => 'Teretana i prodavnica';

  @override
  String get rolesKindShop => 'Prodavnica';

  @override
  String get rolesManage => 'Upravljaj';

  @override
  String get rolesManageBlockedTitle => 'Blokirano';

  @override
  String get rolesManageEditProfile => 'Uredi profil';

  @override
  String get rolesManageEditProfileSubtitle =>
      'Naziv, logo, opis, radno vreme, kontakt';

  @override
  String get rolesManageGymDashboard => 'Kontrolna tabla teretane';

  @override
  String get rolesManageGymDashboardSubtitle =>
      'Članovi, članarine, fakture, raspored, prijave';

  @override
  String get rolesManageLeave => 'Napusti tim';

  @override
  String get rolesManageLeaveBody =>
      'Izgubićete sve uloge koje ovde imate. Vlasnik vas može ponovo pozvati.';

  @override
  String rolesManageLeaveTitle(String business) {
    return 'Napustiti $business?';
  }

  @override
  String get rolesManagePendingBody =>
      'Naš tim proverava ovaj biznis. U međuvremenu možete dovršiti profil; tim, članarine, proizvodi i objave se otključavaju nakon odobrenja.';

  @override
  String get rolesManagePendingTitle => 'Čeka proveru';

  @override
  String get rolesManagePosts => 'Objave';

  @override
  String get rolesManagePostsSubtitle => 'Objavljujte u ime biznisa';

  @override
  String get rolesManageProductsSubtitle =>
      'Dodajte i uređujte ono što prodajete';

  @override
  String get rolesManageProfileGroup => 'Profil i tim';

  @override
  String get rolesManageRejectedHint =>
      'Ispravite navedeno u profilu, pa pošaljite ponovo.';

  @override
  String get rolesManageRejectedTitle => 'Nije odobreno';

  @override
  String get rolesManageResubmit => 'Ponovo pošalji na proveru';

  @override
  String get rolesManageResubmitted => 'Poslato na proveru';

  @override
  String get rolesManageScheduleSubtitle => 'Časovi i smene u ovoj teretani';

  @override
  String get rolesManageTeam => 'Tim';

  @override
  String get rolesManageTeamSubtitle => 'Ko vodi ovo mesto';

  @override
  String get rolesManageTeamSubtitleOwner =>
      'Pozovite osoblje, trenere i suvlasnike';

  @override
  String get rolesManageViewProfile => 'Prikaži profil';

  @override
  String get rolesMenuAdmin => 'Administracija';

  @override
  String get rolesMenuBecomeTrainer => 'Postani trener';

  @override
  String get rolesMenuBecomeTrainerSubtitle =>
      'Časovi, klijenti i alati za ljude koje treniraš';

  @override
  String get rolesMenuBuyMembership => 'Kupi članarinu';

  @override
  String get rolesMenuDoMore => 'Uradi više';

  @override
  String rolesMenuInvitesBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imate $count poziva u tim',
      few: 'Imate $count poziva u tim',
      one: 'Pozvani ste da se pridružite timu',
    );
    return '$_temp0';
  }

  @override
  String get rolesMenuInvitesReview => 'Pogledaj';

  @override
  String get rolesMenuMemberships => 'Članarine i porudžbine';

  @override
  String get rolesMenuMyBusinesses => 'Moje teretane i prodavnice';

  @override
  String get rolesMenuMyShifts => 'Moje smene';

  @override
  String get rolesMenuNutrition => 'Ishrana';

  @override
  String get rolesMenuOwnerOverview => 'Pregled za vlasnike';

  @override
  String get rolesMenuRegisterBusiness => 'Registruj teretanu ili prodavnicu';

  @override
  String get rolesMenuRegisterBusinessSubtitle =>
      'Naš tim je proverava pre nego što postane vidljiva';

  @override
  String get rolesMenuRegisterBusinessSubtitleAdmin => 'Odmah postaje vidljiva';

  @override
  String get rolesMenuReviewQueue => 'Zahtevi za verifikaciju';

  @override
  String get rolesMenuTrainer => 'Trener';

  @override
  String get rolesMenuTrainerClasses => 'Moji časovi';

  @override
  String get rolesMenuTrainerClients => 'Klijenti';

  @override
  String get rolesMenuTrainerSessions => 'Vođeni treninzi';

  @override
  String get rolesMenuTrainerTimetables => 'Rasporedi';

  @override
  String get rolesMenuTraining => 'Trening';

  @override
  String get rolesMiscManageTeam => 'Upravljaj timom';

  @override
  String get rolesMiscMember => 'Član';

  @override
  String get rolesMiscOwner => 'Vlasnik';

  @override
  String get rolesMiscOwnerOf => 'Vlasnik:';

  @override
  String get rolesMiscStaff => 'Osoblje';

  @override
  String get rolesMiscSuperUser => 'Super korisnik';

  @override
  String get rolesMiscSuperUserHint =>
      'Odobrava biznise i upravlja korisnicima';

  @override
  String get rolesMiscTeam => 'Tim';

  @override
  String rolesMiscTeamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova tima',
      few: '$count člana tima',
      one: '1 član tima',
    );
    return '$_temp0';
  }

  @override
  String get rolesMiscTeamHint =>
      'Vlasnici, osoblje i treneri, i otvorene pozivnice';

  @override
  String get rolesMiscTrainer => 'Trener';

  @override
  String get rolesMiscTrainerAt => 'Trener u';

  @override
  String get rolesProfileAllPosts => 'Prikaži sve';

  @override
  String get rolesProfileFollow => 'Prati';

  @override
  String rolesProfileFollowers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pratilaca',
      few: '$count pratioca',
      one: '1 pratilac',
    );
    return '$_temp0';
  }

  @override
  String get rolesProfileFollowing => 'Pratite';

  @override
  String get rolesProfileMemberships => 'Članarine';

  @override
  String get rolesProfileOwners => 'Vlasnici';

  @override
  String get rolesProfilePosts => 'Objave';

  @override
  String get rolesProfileProducts => 'Proizvodi';

  @override
  String get rolesProfileTrainers => 'Treneri';

  @override
  String get rolesProfileYouAre => 'Vi ste';

  @override
  String rolesReviewApplied(String date) {
    return 'Prijavljeno $date';
  }

  @override
  String get rolesReviewApprove => 'Odobri';

  @override
  String get rolesReviewBlock => 'Blokiraj';

  @override
  String rolesReviewBlockTitle(String business) {
    return 'Blokirati $business?';
  }

  @override
  String rolesReviewDone(String business, String status) {
    return '$business: $status';
  }

  @override
  String get rolesReviewEmpty => 'Ovde nema ničega';

  @override
  String rolesReviewNote(String note) {
    return 'Napomena: $note';
  }

  @override
  String get rolesReviewReason => 'Razlog';

  @override
  String get rolesReviewReasonHint => 'Vlasnik vidi ovo';

  @override
  String get rolesReviewReject => 'Odbij';

  @override
  String rolesReviewRejectTitle(String business) {
    return 'Odbiti $business?';
  }

  @override
  String get rolesReviewUnblock => 'Ponovo odobri';

  @override
  String get rolesRoleCoOwner => 'Suvlasnik';

  @override
  String get rolesRoleOwner => 'Vlasnik';

  @override
  String get rolesRoleStaff => 'Osoblje';

  @override
  String get rolesRoleTrainer => 'Trener';

  @override
  String get rolesSearchAll => 'Sve';

  @override
  String get rolesSearchEmpty => 'Ništa nije pronađeno';

  @override
  String get rolesSearchHint => 'Naziv ili lokacija';

  @override
  String get rolesSearchTitle => 'Pronađi teretane i prodavnice';

  @override
  String get rolesSettingsStopTrainer => 'Prestani';

  @override
  String rolesSettingsStopTrainerBody(String gyms) {
    return 'Prestaćete da budete trener i u: $gyms. Klijenti i časovi ostaju.';
  }

  @override
  String get rolesSettingsStopTrainerTitle => 'Prestati da budete trener?';

  @override
  String get rolesSettingsTrainer => 'Ja sam trener';

  @override
  String get rolesSettingsTrainerSubtitle =>
      'Trenerski alati u početnom meniju';

  @override
  String get rolesStatusApproved => 'Odobreno';

  @override
  String get rolesStatusBlocked => 'Blokirano';

  @override
  String get rolesStatusPending => 'Čeka proveru';

  @override
  String get rolesStatusRejected => 'Nije odobreno';

  @override
  String rolesTeamActionsFor(String name) {
    return 'Radnje za $name';
  }

  @override
  String rolesTeamAddRoleSelf(String role) {
    return 'Dodaj mi i ulogu: $role';
  }

  @override
  String get rolesTeamByEmail => 'Putem e-pošte';

  @override
  String get rolesTeamByEmailHint =>
      'Za nekoga ko je već na Gym Bro dovoljna je e-pošta. Za novu osobu dodajte i ime i korisničko ime; dobiće e-poruku za pravljenje naloga, a zatim poziv.';

  @override
  String rolesTeamCancelInvite(String role) {
    return 'Otkaži poziv: $role';
  }

  @override
  String get rolesTeamEmail => 'E-pošta';

  @override
  String get rolesTeamExplainer =>
      'Vlasnici i treneri se vide na javnom profilu, osoblje ne. Novi ljudi se pridružuju kada prihvate poziv.';

  @override
  String get rolesTeamFindPerson => 'Na Gym Bro';

  @override
  String get rolesTeamFirstName => 'Ime';

  @override
  String get rolesTeamInvite => 'Pozovi';

  @override
  String rolesTeamInviteAs(String role) {
    return 'Pozovi kao: $role';
  }

  @override
  String get rolesTeamInviteRole => 'Kao';

  @override
  String get rolesTeamInviteSent => 'Poziv je poslat';

  @override
  String rolesTeamInviteTitle(String business) {
    return 'Poziv u $business';
  }

  @override
  String get rolesTeamLastName => 'Prezime';

  @override
  String get rolesTeamOwnerHint =>
      'Sve što vlasnik može, uključujući tim, cene i brisanje biznisa.';

  @override
  String rolesTeamRemoveAs(String role) {
    return 'Ukloni kao: $role';
  }

  @override
  String get rolesTeamRoleAdded => 'Uloga je dodata';

  @override
  String get rolesTeamSendInvite => 'Pošalji poziv';

  @override
  String get rolesTeamStaffHint =>
      'Recepcija i prodavnica: članovi, članarine, fakture, proizvodi, porudžbine i profil. Ne prikazuje se na profilu.';

  @override
  String rolesTeamStopBeing(String role) {
    return 'Prestani da budeš: $role';
  }

  @override
  String rolesTeamTitle(String business) {
    return 'Tim · $business';
  }

  @override
  String get rolesTeamTrainerHint =>
      'Drži časove, trenira članove i objavljuje. Na profilu piše \"Trener u\".';

  @override
  String get rolesTeamUsername => 'Korisničko ime';

  @override
  String rolesTeamYou(String name) {
    return '$name (vi)';
  }

  @override
  String get rolesVerified => 'Verifikovao Gym Bro';

  @override
  String get settingsLanguage => 'Jezik';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageSerbian => 'Srpski';

  @override
  String get settingsLanguageSystem => 'Podrazumevani jezik sistema';

  @override
  String get shareBusinessAction => 'Podeli';

  @override
  String get shareProductAction => 'Podeli proizvod';

  @override
  String get shareProfileAction => 'Podeli profil';

  @override
  String get shareSendAction => 'Pošalji';

  @override
  String get shareSheetAddToStory => 'Dodaj u priču';

  @override
  String shareSheetFailed(String error) {
    return 'Slanje nije uspelo: $error';
  }

  @override
  String shareSheetGroupMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova',
      few: '$count člana',
      one: '1 član',
    );
    return '$_temp0';
  }

  @override
  String get shareSheetLoadFailed => 'Ćaskanja nije moguće učitati';

  @override
  String get shareSheetMessageHint => 'Napišite poruku…';

  @override
  String get shareSheetNoChats =>
      'Još nema ćaskanja — potražite nekoga kome ćete ovo poslati.';

  @override
  String get shareSheetNoResults => 'Nema rezultata';

  @override
  String get shareSheetPeople => 'Ljudi';

  @override
  String get shareSheetRecent => 'Nedavna ćaskanja';

  @override
  String get shareSheetSearchHint => 'Pretraži ljude';

  @override
  String get shareSheetSend => 'Pošalji';

  @override
  String shareSheetSendTo(int count) {
    return 'Pošalji ($count)';
  }

  @override
  String shareSheetSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poslato u $count ćaskanja',
      few: 'Poslato u $count ćaskanja',
      one: 'Poslato',
    );
    return '$_temp0';
  }

  @override
  String get shareSheetShareAsPost => 'Podeli kao objavu';

  @override
  String shareSheetSomeFailed(String names) {
    return 'Nije poslato: $names';
  }

  @override
  String get shareSheetTitle => 'Podeli';

  @override
  String get sharedExpiredStoryBody => 'Priče su vidljive samo 24 sata.';

  @override
  String get sharedExpiredStoryTitle => 'Priča je istekla';

  @override
  String get sharedKindGym => 'Teretana';

  @override
  String get sharedKindPost => 'Objava';

  @override
  String get sharedKindProduct => 'Proizvod';

  @override
  String get sharedKindProfile => 'Profil';

  @override
  String get sharedKindShop => 'Prodavnica';

  @override
  String get sharedKindStory => 'Priča';

  @override
  String get sharedLoading => 'Učitavanje…';

  @override
  String sharedPostOf(String name) {
    return 'Objava – $name';
  }

  @override
  String get sharedPreviewBusiness => 'Podelio/la je stranicu';

  @override
  String get sharedPreviewDayPlan => 'Podelio/la je dnevni plan';

  @override
  String get sharedPreviewExercise => 'Podelio/la je vežbu';

  @override
  String get sharedPreviewFood => 'Podelio/la je namirnicu';

  @override
  String get sharedPreviewMeal => 'Podelio/la je obrok';

  @override
  String get sharedPreviewMealPlan => 'Podelio/la je program ishrane';

  @override
  String get sharedPreviewPost => 'Podelio/la je objavu';

  @override
  String get sharedPreviewProduct => 'Podelio/la je proizvod';

  @override
  String get sharedPreviewProfile => 'Podelio/la je profil';

  @override
  String get sharedPreviewRecipe => 'Podelio/la je recept';

  @override
  String get sharedPreviewRoutine => 'Podelio/la je program treninga';

  @override
  String get sharedPreviewStory => 'Podelio/la je priču';

  @override
  String get sharedPreviewWorkout => 'Podelio/la je trening';

  @override
  String get sharedPrivateChip => 'Privatan nalog';

  @override
  String get sharedPrivateItemBody =>
      'Vide ga samo autor i oni sa kojima je podeljeno.';

  @override
  String sharedPrivateItemTitle(String kind) {
    return '$kind – privatno';
  }

  @override
  String get sharedPrivatePostBody =>
      'Samo odobreni pratioci mogu da vide ovu objavu.';

  @override
  String get sharedPrivatePostTitle => 'Ovaj nalog je privatan';

  @override
  String get sharedPrivateStoryBody =>
      'Samo odobreni pratioci mogu da vide ovu priču.';

  @override
  String get sharedPrivateStoryTitle => 'Ova priča je privatna';

  @override
  String get sharedStoryExpiredShort => 'Priča je istekla';

  @override
  String get sharedStoryGoneShort => 'Priča nije dostupna';

  @override
  String sharedStoryOf(String name) {
    return 'Priča – $name';
  }

  @override
  String sharedStoryReactedPreview(String emoji) {
    return 'Reagovao/la je sa $emoji na priču';
  }

  @override
  String get sharedStoryReactedTheirs => 'Reagovali ste na njegovu/njenu priču';

  @override
  String get sharedStoryReactedYours => 'Reagovao/la je na vašu priču';

  @override
  String sharedStoryRepliedPreview(String text) {
    return 'Odgovor na priču: $text';
  }

  @override
  String get sharedStoryRepliedTheirs =>
      'Odgovorili ste na njegovu/njenu priču';

  @override
  String get sharedStoryRepliedYours => 'Odgovorio/la je na vašu priču';

  @override
  String get sharedUnavailableAccountTitle => 'Nalog nije dostupan';

  @override
  String get sharedUnavailableBody =>
      'Ovaj sadržaj je uklonjen ili ga više ne možete videti.';

  @override
  String get sharedUnavailablePostTitle => 'Objava nije dostupna';

  @override
  String get sharedUnavailableStoryTitle => 'Priča nije dostupna';

  @override
  String get sharedUnavailableTitle => 'Više nije dostupno';

  @override
  String get shellActivateAccount => 'Aktiviraj nalog';

  @override
  String get shellActivateInviteIntro =>
      'Unesi šestocifreni kod iz imejla sa pozivnicom, svoju imejl adresu i lozinku koju želiš da koristiš.';

  @override
  String get shellActivateInviteTitle => 'Aktiviraj pozivnicu';

  @override
  String get shellAddUser => 'Dodaj korisnika';

  @override
  String get shellAlreadyYourEmail => 'To je već tvoj imejl';

  @override
  String get shellAuthEmail => 'Imejl';

  @override
  String get shellAuthFirstName => 'Ime';

  @override
  String get shellAuthInvalidEmail => 'Unesi ispravan imejl';

  @override
  String get shellAuthLastName => 'Prezime';

  @override
  String get shellAuthPassword => 'Lozinka';

  @override
  String shellAuthPasswordMin(int count) {
    return 'Najmanje $count karaktera';
  }

  @override
  String get shellAuthUsername => 'Korisničko ime';

  @override
  String get shellAvatarAdd => 'Dodaj profilnu fotografiju';

  @override
  String get shellAvatarChange => 'Promeni profilnu fotografiju';

  @override
  String get shellChange => 'Promeni';

  @override
  String get shellChangeEmail => 'Promeni imejl';

  @override
  String get shellChangeEmailIntro =>
      'Poslaćemo link za potvrdu na novu adresu. Imejl će se promeniti kada ga otvoriš.';

  @override
  String get shellChangePassword => 'Promeni lozinku';

  @override
  String get shellChats => 'Poruke';

  @override
  String shellChatsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poruke, $count nepročitanih razgovora',
      few: 'Poruke, $count nepročitana razgovora',
      one: 'Poruke, 1 nepročitan razgovor',
    );
    return '$_temp0';
  }

  @override
  String get shellCheckEmailBody =>
      'Poslali smo ti link za potvrdu. Potvrdi imejl pre prijave.';

  @override
  String get shellCheckEmailTitle => 'Proveri imejl';

  @override
  String get shellClearSearch => 'Obriši pretragu';

  @override
  String get shellConfirmNewEmailTitle => 'Potvrdi novi imejl';

  @override
  String get shellConfirmNewPassword => 'Potvrdi novu lozinku';

  @override
  String get shellConfirmPassword => 'Potvrdi lozinku';

  @override
  String get shellContinueWithGoogle => 'Nastavi sa Google nalogom';

  @override
  String shellCouldNotOpenUrl(String url) {
    return 'Nije moguće otvoriti $url';
  }

  @override
  String get shellCreateAccount => 'Napravi nalog';

  @override
  String get shellCreateUser => 'Napravi korisnika';

  @override
  String get shellCurrentPassword => 'Trenutna lozinka';

  @override
  String get shellDeleteAccount => 'Obriši nalog';

  @override
  String get shellDeleteAccountFailed => 'Brisanje naloga nije uspelo';

  @override
  String get shellDeleteAccountMessage =>
      'Ovim se trajno brišu tvoj nalog, članarine i istorija plaćanja. Ovo se ne može poništiti.';

  @override
  String get shellDeleteAccountSubtitle => 'Trajno ukloni svoj nalog';

  @override
  String get shellDeleteAccountTitle => 'Obrisati nalog?';

  @override
  String get shellDeleteConfirmWord => 'OBRIŠI';

  @override
  String shellDeleteUserMessage(String name) {
    return 'Ovim se trajno brišu nalog, članarine i istorija plaćanja korisnika $name. Ovo se ne može poništiti.';
  }

  @override
  String shellDeleteUserTitle(String name) {
    return 'Obrisati korisnika $name?';
  }

  @override
  String shellEditUser(String name) {
    return 'Izmeni korisnika $name';
  }

  @override
  String get shellEditUserTitle => 'Izmena korisnika';

  @override
  String get shellForgotPasswordIntro =>
      'Unesi imejl i poslaćemo ti link za resetovanje lozinke.';

  @override
  String get shellForgotPasswordLink => 'Zaboravio si lozinku?';

  @override
  String get shellForgotPasswordTitle => 'Zaboravljena lozinka';

  @override
  String get shellGoToLogin => 'Idi na prijavu';

  @override
  String get shellGoogleFailed => 'Prijava preko Google naloga nije uspela';

  @override
  String get shellGoogleNoIdToken => 'Google nije vratio ID token';

  @override
  String get shellGoogleNotSupported =>
      'Prijava preko Google naloga nije podržana na ovom uređaju';

  @override
  String get shellHaveAccountLogIn => 'Već imaš nalog? Prijavi se';

  @override
  String get shellHaveInviteCode => 'Imaš kod pozivnice?';

  @override
  String get shellHidePassword => 'Sakrij lozinku';

  @override
  String get shellHidePasswords => 'Sakrij lozinke';

  @override
  String get shellHomeBackToLogin => 'Nazad na prijavu';

  @override
  String get shellHomeLogOut => 'Odjavi se';

  @override
  String get shellHomeNotifications => 'Obaveštenja';

  @override
  String shellHomeNotificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obaveštenja, $count nepročitanih',
      few: 'Obaveštenja, $count nepročitana',
      one: 'Obaveštenja, $count nepročitano',
    );
    return '$_temp0';
  }

  @override
  String get shellHomeProfileLoadFailed => 'Učitavanje profila nije uspelo';

  @override
  String get shellHomeReturnToAdmin => 'Nazad na admin nalog';

  @override
  String shellHomeViewingAs(String name) {
    return 'Prikaz kao $name';
  }

  @override
  String get shellHubCheckIn => 'Prijava dolaska';

  @override
  String get shellHubCheckInSubtitle => 'Pokaži svoj kod na recepciji';

  @override
  String get shellHubClassesSubtitle => 'Pregledaj i rezerviši grupne časove';

  @override
  String get shellHubExercises => 'Vežbe';

  @override
  String get shellHubFoodDiary => 'Dnevnik ishrane';

  @override
  String get shellHubMealPlans => 'Planovi ishrane';

  @override
  String get shellHubProgress => 'Napredak';

  @override
  String get shellHubSessions => 'Sesije';

  @override
  String get shellHubStore => 'Prodavnica';

  @override
  String get shellHubStoreSubtitle => 'Suplementi, oprema i tvoje porudžbine';

  @override
  String get shellHubWorkouts => 'Treninzi';

  @override
  String get shellImageAddPhoto => 'Dodaj fotografiju';

  @override
  String get shellImageChange => 'Promeni fotografiju';

  @override
  String get shellImageChooseFromGallery => 'Izaberi iz galerije';

  @override
  String get shellImageTakePhoto => 'Fotografiši';

  @override
  String shellImageUploadFailed(String error) {
    return 'Otpremanje nije uspelo: $error';
  }

  @override
  String get shellImageUploading => 'Otpremanje fotografije';

  @override
  String shellImpersonateBody(String email) {
    return 'Videćeš aplikaciju tačno kao $email i moći ćeš da radiš u njegovo ime. Ovo se beleži u dnevniku aktivnosti. Koristi „Nazad na admin nalog“ (ili se odjavi) da se vratiš na svoj nalog.';
  }

  @override
  String get shellImpersonateConfirm => 'Prijavi se kao korisnik';

  @override
  String shellImpersonateTitle(String name) {
    return 'Prijaviti se kao $name?';
  }

  @override
  String get shellInvitationTitle => 'Pozivnica';

  @override
  String shellInviteAccept(String entity) {
    return 'Prihvati — pridruži se timu $entity';
  }

  @override
  String get shellInviteAccepted => 'Prihvaćeno';

  @override
  String shellInviteBody(String entity, String role) {
    return 'Pozvan si da radiš u timu $entity kao $role.';
  }

  @override
  String get shellInviteCode => 'Kod pozivnice';

  @override
  String get shellInviteCodeHint => 'Šestocifreni kod';

  @override
  String get shellInviteCodeInvalid => 'Unesi šestocifreni kod';

  @override
  String get shellInviteDecline => 'Odbij';

  @override
  String get shellInviteDeclined => 'Odbio si ovu pozivnicu';

  @override
  String get shellInviteDeclinedChip => 'Odbijeno';

  @override
  String shellInviteJoined(String entity, String role) {
    return 'Pridružio si se timu $entity kao $role';
  }

  @override
  String get shellInviteOrganisationFallback => 'organizacije';

  @override
  String get shellInvitePending => 'Čeka odgovor';

  @override
  String get shellInvoices => 'Fakture';

  @override
  String get shellLoadMore => 'Učitaj još';

  @override
  String get shellLogIn => 'Prijavi se';

  @override
  String get shellLogInInstead => 'Prijavi se umesto toga';

  @override
  String get shellMarkAllRead => 'Označi sve kao pročitano';

  @override
  String get shellMuteBilling => 'Plaćanja';

  @override
  String get shellMuteBillingDescription =>
      'Fakture, uplate i članarine koje ističu';

  @override
  String get shellMuteClasses => 'Časovi';

  @override
  String get shellMuteClassesDescription =>
      'Podsetnici, izmene i otkazivanja časova';

  @override
  String get shellMuteCoaching => 'Trening sa trenerom';

  @override
  String get shellMuteCoachingDescription =>
      'Dodeljene rutine i planovi, komentari na treninge';

  @override
  String get shellMuteCommunity => 'Zajednica';

  @override
  String get shellMuteCommunityDescription =>
      'Vesti iz teretane, komentari, odgovori i reakcije na tvoje objave';

  @override
  String get shellMuteFootnote =>
      'Pozivnice uvek stižu. Utišana obaveštenja se i dalje prikazuju u aplikaciji.';

  @override
  String get shellMuteMessages => 'Poruke';

  @override
  String get shellMuteMessagesDescription => 'Nove poruke i dodavanje u grupe';

  @override
  String get shellMuteShop => 'Prodavnica';

  @override
  String get shellMuteShopDescription =>
      'Status porudžbina, nove porudžbine i dopune zaliha';

  @override
  String get shellMuteSocial => 'Pratioci i prijatelji';

  @override
  String get shellMuteSocialDescription =>
      'Novi pratioci, zahtevi za praćenje i prijateljstvo';

  @override
  String get shellMuteStaff => 'Osoblje';

  @override
  String get shellMuteStaffDescription => 'Smene i novi ljudi u tvom biznisu';

  @override
  String get shellMyMembership => 'Moja članarina';

  @override
  String get shellMyMembershipSubtitle => 'Plan, plaćanje i računi';

  @override
  String get shellMyOrders => 'Moje porudžbine';

  @override
  String get shellMyOrdersSubtitle => 'Porudžbine iz prodavnice i preuzimanja';

  @override
  String get shellMyProgress => 'Moj napredak';

  @override
  String get shellMyProgressSubtitle => 'Dizanja, telesna težina i nizovi';

  @override
  String get shellNewEmail => 'Novi imejl';

  @override
  String get shellNewPassword => 'Nova lozinka';

  @override
  String get shellNewUserTitle => 'Novi korisnik';

  @override
  String get shellNoAccountSignUp => 'Nemaš nalog? Registruj se';

  @override
  String shellNoLongerMember(String name) {
    return '$name više nije član';
  }

  @override
  String get shellNoNotifications => 'Još nema obaveštenja';

  @override
  String get shellNoUsers => 'Još nema korisnika';

  @override
  String get shellNoUsersFound => 'Nema pronađenih korisnika';

  @override
  String get shellNotificationUnread => 'Nepročitano';

  @override
  String get shellOffline => 'Nisi na mreži — prikazuju se sačuvani podaci';

  @override
  String shellOfflinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nisi na mreži — prikazuju se sačuvani podaci · $count izmena čeka sinhronizaciju',
      few:
          'Nisi na mreži — prikazuju se sačuvani podaci · $count izmene čekaju sinhronizaciju',
      one:
          'Nisi na mreži — prikazuju se sačuvani podaci · $count izmena čeka sinhronizaciju',
    );
    return '$_temp0';
  }

  @override
  String get shellOr => 'ili';

  @override
  String get shellOwnerAllInvoices => 'Sve fakture';

  @override
  String get shellPasswordChanged => 'Lozinka je promenjena';

  @override
  String get shellPasswordsDontMatch => 'Lozinke se ne poklapaju';

  @override
  String get shellPlatformOverview => 'Pregled platforme';

  @override
  String get shellProfileUpdated => 'Profil je ažuriran';

  @override
  String get shellPushChannelDescription =>
      'Podsetnici za časove, porudžbine, članarine i poruke';

  @override
  String get shellPushNotifications => 'Push obaveštenja';

  @override
  String get shellPushNotificationsSubtitle => 'Upozorenja na ovom telefonu';

  @override
  String get shellPushUnavailable =>
      'Push obaveštenja nisu dostupna u ovoj verziji. Sve ćeš i dalje naći pod ikonom zvona; ova podešavanja važe na uređajima koji podržavaju push.';

  @override
  String shellResetLinkSent(String email) {
    return 'Poslali smo link za resetovanje lozinke na $email.';
  }

  @override
  String get shellResetPasswordIntro => 'Unesi novu lozinku za svoj nalog.';

  @override
  String get shellResetPasswordTitle => 'Resetovanje lozinke';

  @override
  String get shellSaveChanges => 'Sačuvaj izmene';

  @override
  String get shellSendLink => 'Pošalji link';

  @override
  String get shellSendMePushesAbout => 'Šalji mi obaveštenja o';

  @override
  String get shellSendResetLink => 'Pošalji link za resetovanje';

  @override
  String get shellSetNewPassword => 'Postavi novu lozinku';

  @override
  String get shellSettings => 'Podešavanja';

  @override
  String get shellSettingsAccount => 'Nalog';

  @override
  String get shellSettingsAppearance => 'Izgled';

  @override
  String shellSettingsSaveFailed(String error) {
    return 'Čuvanje nije uspelo: $error';
  }

  @override
  String get shellSettingsSubtitle => 'Tema, jedinice, obaveštenja, nalog';

  @override
  String get shellSettingsTheme => 'Tema';

  @override
  String get shellSettingsUnits => 'Jedinice';

  @override
  String get shellSettingsWeight => 'Težina';

  @override
  String get shellShowMore => 'Prikaži još';

  @override
  String get shellShowPassword => 'Prikaži lozinku';

  @override
  String get shellShowPasswords => 'Prikaži lozinke';

  @override
  String get shellSignInAsThisUser => 'Prijavi se kao ovaj korisnik';

  @override
  String get shellSignUp => 'Registruj se';

  @override
  String get shellSignupEmailTaken => 'Nalog sa ovim imejlom već postoji.';

  @override
  String get shellSignupEnterCode => 'Unesi kod';

  @override
  String shellSignupPendingInviteBody(String email) {
    return 'Nalog za $email je već napravljen preko pozivnice. Ponovo smo poslali imejl sa pozivnicom — unesi šestocifreni kod iz njega da aktiviraš nalog.';
  }

  @override
  String get shellSignupPendingInviteTitle => 'Imaš pozivnicu na čekanju';

  @override
  String get shellStatsActiveMemberships => 'Aktivne članarine';

  @override
  String shellStatsEndsInDays(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'za $days dana ($date)',
      few: 'za $days dana ($date)',
      one: 'za $days dan ($date)',
    );
    return '$_temp0';
  }

  @override
  String shellStatsEndsOn(String gym, String when) {
    return '$gym · ističe $when';
  }

  @override
  String get shellStatsEndsToday => 'danas';

  @override
  String get shellStatsEndsTomorrow => 'sutra';

  @override
  String get shellStatsExpiringSoon => 'Uskoro ističu';

  @override
  String shellStatsGymCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teretana',
      few: '$count teretane',
      one: '$count teretana',
    );
    return '$_temp0';
  }

  @override
  String get shellStatsInvoicesThisMonth => 'Fakture ovog meseca';

  @override
  String get shellStatsMembers => 'Članovi';

  @override
  String get shellStatsNext14Days => 'narednih 14 dana';

  @override
  String get shellStatsNoneExpiring =>
      'Nijedna članarina ne ističe u naredne dve nedelje';

  @override
  String get shellStatsStaff => 'Osoblje';

  @override
  String get shellStatsUnpaidInvoices => 'Neplaćene fakture';

  @override
  String get shellTabClasses => 'Časovi';

  @override
  String get shellTabDiscover => 'Otkrij';

  @override
  String get shellTabFeed => 'Objave';

  @override
  String get shellTabGym => 'Teretana';

  @override
  String get shellTabHome => 'Početna';

  @override
  String get shellTabMembership => 'Članarina';

  @override
  String get shellTabProfile => 'Profil';

  @override
  String get shellTabSchedule => 'Raspored';

  @override
  String get shellTabUsers => 'Korisnici';

  @override
  String get shellThemeDark => 'Tamna';

  @override
  String get shellThemeLight => 'Svetla';

  @override
  String get shellThemeSystem => 'Sistemska';

  @override
  String shellTimeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pre $count dana',
      few: 'pre $count dana',
      one: 'pre $count dan',
    );
    return '$_temp0';
  }

  @override
  String shellTimeDaysShort(int count) {
    return '$count d';
  }

  @override
  String shellTimeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pre $count sati',
      few: 'pre $count sata',
      one: 'pre $count sat',
    );
    return '$_temp0';
  }

  @override
  String shellTimeHoursShort(int count) {
    return '$count h';
  }

  @override
  String shellTimeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pre $count minuta',
      few: 'pre $count minuta',
      one: 'pre $count minut',
    );
    return '$_temp0';
  }

  @override
  String shellTimeMinutesShort(int count) {
    return '$count min';
  }

  @override
  String get shellTimeNow => 'sada';

  @override
  String shellTypeToConfirm(String text) {
    return 'Ukucaj $text za potvrdu.';
  }

  @override
  String get shellUnitKilograms => 'Kilogrami';

  @override
  String get shellUnitPounds => 'Funte';

  @override
  String get shellUserSearchAdd => 'Dodaj';

  @override
  String shellUserSearchAddLabel(String name) {
    return 'Dodaj korisnika $name';
  }

  @override
  String get shellUserSearchAdding => 'Dodavanje';

  @override
  String get shellUserSearchHint => 'Pretraži po imenu ili korisničkom imenu';

  @override
  String socialActiveAgo(String when) {
    return 'Aktivan/na $when';
  }

  @override
  String get socialActiveNow => 'Aktivan/na sada';

  @override
  String get socialCamera => 'Kamera';

  @override
  String get socialFile => 'Fajl';

  @override
  String get socialFileTooLarge => 'Fajlovi mogu imati najviše 50 MB.';

  @override
  String get socialGallery => 'Fotografije i video';

  @override
  String get socialRecordVideo => 'Snimi video';

  @override
  String get socialRetry => 'Pokušaj ponovo';

  @override
  String get socialTakePhoto => 'Snimi fotografiju';

  @override
  String socialTyping(String name) {
    return '$name kuca…';
  }

  @override
  String get socialTypingSeveral => 'Više osoba kuca…';

  @override
  String get socialUploadFailed => 'Otpremanje nije uspelo. Pokušajte ponovo.';

  @override
  String storyActivityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pregleda',
      few: '$count pregleda',
      one: '1 pregled',
      zero: 'Aktivnost',
    );
    return '$_temp0';
  }

  @override
  String get storyAddTooltip => 'Dodaj u svoju priču';

  @override
  String get storyArchivedLabel => 'Arhivirano';

  @override
  String get storyClose => 'Zatvori';

  @override
  String get storyCloseFriends => 'Bliski prijatelji';

  @override
  String get storyComposerBackground => 'Boja pozadine';

  @override
  String get storyComposerCaptionHint => 'Dodaj opis…';

  @override
  String get storyComposerDiscard => 'Odbaci';

  @override
  String get storyComposerDiscardTitle => 'Odbaciti ovu priču?';

  @override
  String get storyComposerEdit => 'Uredi';

  @override
  String get storyComposerEmpty => 'Dodaj fotografiju, video ili tekst';

  @override
  String get storyComposerPickMedia => 'Fotografija ili video';

  @override
  String get storyComposerPosting => 'Deljenje…';

  @override
  String get storyComposerRemoveMedia => 'Ukloni fotografiju ili video';

  @override
  String get storyComposerShare => 'Podeli u priču';

  @override
  String get storyComposerTextHint => 'Napiši nešto…';

  @override
  String get storyComposerTitle => 'Nova priča';

  @override
  String get storyDelete => 'Obriši priču';

  @override
  String get storyDeleteConfirmBody =>
      'Biće uklonjena iz tvoje priče i iz arhive.';

  @override
  String get storyDeleteConfirmTitle => 'Obrisati ovu priču?';

  @override
  String get storyDeleted => 'Priča je obrisana';

  @override
  String get storyHighlightAction => 'Istakni';

  @override
  String get storyHighlightAddStories => 'Dodaj priče';

  @override
  String get storyHighlightAddTo => 'Dodaj u istaknuto';

  @override
  String storyHighlightAddedTo(String title) {
    return 'Dodato u $title';
  }

  @override
  String get storyHighlightCover => 'Naslovna';

  @override
  String get storyHighlightCoverHint => 'Dodirni priču da bude naslovna.';

  @override
  String storyHighlightCreated(String title) {
    return 'Istaknuto „$title” je napravljeno';
  }

  @override
  String get storyHighlightDelete => 'Obriši istaknuto';

  @override
  String get storyHighlightDeleteBody =>
      'Njegove priče ostaju u tvojoj arhivi.';

  @override
  String get storyHighlightDeleteTitle => 'Obrisati ovo istaknuto?';

  @override
  String get storyHighlightDeleted => 'Istaknuto je obrisano';

  @override
  String get storyHighlightEdit => 'Izmeni istaknuto';

  @override
  String get storyHighlightKeepStory => 'Zadrži u istaknutom';

  @override
  String get storyHighlightNameLabel => 'Naziv istaknutog';

  @override
  String get storyHighlightNeedsStory =>
      'Zadrži bar jednu priču ili obriši istaknuto';

  @override
  String get storyHighlightNew => 'Novo';

  @override
  String get storyHighlightNewTitle => 'Novo istaknuto';

  @override
  String get storyHighlightNext => 'Dalje';

  @override
  String get storyHighlightNoArchive =>
      'U arhivi još nema priča. Priče koje objaviš čuvaju se tamo posle 24 sata.';

  @override
  String get storyHighlightPickTitle => 'Izaberi priče';

  @override
  String get storyHighlightRemoveStory => 'Ukloni iz istaknutog';

  @override
  String get storyHighlightRename => 'Preimenuj istaknuto';

  @override
  String get storyHighlightSaved => 'Istaknuto je ažurirano';

  @override
  String get storyHighlightStories => 'Priče';

  @override
  String get storyLike => 'Sviđa mi se';

  @override
  String get storyLoadFailed => 'Nije moguće učitati priče';

  @override
  String get storyMore => 'Još';

  @override
  String get storyNew => 'Nova priča';

  @override
  String get storyNoViewers => 'Niko još nije pogledao ovu priču';

  @override
  String get storyPollAdd => 'Dodaj anketu';

  @override
  String get storyPollAddOption => 'Dodaj opciju';

  @override
  String get storyPollDone => 'Gotovo';

  @override
  String get storyPollEdit => 'Izmeni anketu';

  @override
  String get storyPollEditorTitle => 'Anketa';

  @override
  String storyPollOptionLabel(int number) {
    return 'Opcija $number';
  }

  @override
  String get storyPollQuestionHint => 'Postavi pitanje (opciono)';

  @override
  String get storyPollRemove => 'Ukloni anketu';

  @override
  String get storyPollRemoveOption => 'Ukloni opciju';

  @override
  String storyPollVotedFor(String option) {
    return 'Glasao/la: $option';
  }

  @override
  String storyPollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count glasova',
      few: '$count glasa',
      one: '1 glas',
      zero: 'Još nema glasova',
    );
    return '$_temp0';
  }

  @override
  String get storyPosted => 'Dodato u tvoju priču';

  @override
  String get storyQuickReactions => 'Brze reakcije';

  @override
  String get storyReactionSent => 'Reakcija je poslata';

  @override
  String get storyReplySent => 'Odgovor je poslat';

  @override
  String get storySend => 'Pošalji';

  @override
  String get storySendMessageHint => 'Pošalji poruku';

  @override
  String get storySendTo => 'Pošalji…';

  @override
  String storyTraySeen(String name) {
    return 'Priča korisnika $name';
  }

  @override
  String storyTrayUnseen(String name) {
    return 'Priča korisnika $name, nije pogledana';
  }

  @override
  String get storyUnavailable => 'Ova priča više nije dostupna';

  @override
  String get storyUnlike => 'Ne sviđa mi se više';

  @override
  String storyViewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pregleda',
      few: '$count pregleda',
      one: '1 pregled',
      zero: 'Još nema pregleda',
    );
    return '$_temp0';
  }

  @override
  String get storyYourStory => 'Tvoja priča';

  @override
  String get streakAtRiskTitle => 'Tvoj niz je u opasnosti';

  @override
  String streakAtRiskToday(String name) {
    return '$name je planiran za danas.';
  }

  @override
  String streakAtRiskWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count treninga ove nedelje ga održava.',
      few: 'Još $count treninga ove nedelje ga održavaju.',
      one: 'Još $count trening ove nedelje ga održava.',
    );
    return '$_temp0';
  }

  @override
  String streakAtRiskYesterday(String name) {
    return 'Jučerašnji $name još nije upisan. Imaš vremena do ponoći.';
  }

  @override
  String streakBadgeAt(int count) {
    return '$count zaredom';
  }

  @override
  String get streakBadges => 'Bedževi';

  @override
  String streakBest(int count) {
    return 'Najbolji: $count';
  }

  @override
  String streakEventBroken(int streak) {
    return 'Niz od $streak treninga je prekinut';
  }

  @override
  String get streakEventFreezeEarned =>
      'Savršena nedelja, dobijeno zamrzavanje';

  @override
  String streakEventFreezeUsed(int streak) {
    return 'Zamrzavanje je sačuvalo tvoj niz od $streak treninga';
  }

  @override
  String streakEventTier(String tier, int streak) {
    return 'Osvojen bedž $tier ($streak zaredom)';
  }

  @override
  String streakFreezes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zamrzavanja',
      few: '$count zamrzavanja',
      one: '$count zamrzavanje',
      zero: 'Nema zamrzavanja',
    );
    return '$_temp0';
  }

  @override
  String streakFreezesHelp(int max) {
    return 'Zamrzavanje čuva tvoj niz kada propustiš trening. Dobijaš jedno za svaku savršenu nedelju (najviše $max).';
  }

  @override
  String get streakGymBoards => 'Tabele teretana';

  @override
  String get streakHistory => 'Istorija';

  @override
  String get streakLoadFailed => 'Nije moguće učitati tvoj niz.';

  @override
  String get streakMuteDescription =>
      'Podsetnici kada je niz u opasnosti, zamrzavanja, novi bedževi';

  @override
  String get streakMuteLabel => 'Niz treninga';

  @override
  String streakNextBadge(String tier) {
    return 'Sledeće: $tier';
  }

  @override
  String get streakNone => 'Još nemaš niz. Upiši trening i započni ga!';

  @override
  String get streakPlannedWorkout => 'trening';

  @override
  String get streakProfileBadges => 'Bedževi niza';

  @override
  String get streakProgressHintNone => 'Upiši trening da započneš';

  @override
  String get streakProgressHintOk => 'Na dobrom si putu ove nedelje';

  @override
  String get streakProgressHintRisk => 'Treniraj danas da ga održiš';

  @override
  String get streakProgressTile => 'Niz treninga';

  @override
  String streakRankAt(int rank, String gym) {
    return '#$rank u $gym';
  }

  @override
  String streakRankOf(int rank, int total) {
    return '#$rank od $total';
  }

  @override
  String get streakRuleBadges =>
      'Bedževi: Bronza 10, Srebro 50, Zlato 100, Rubin 200, Smaragd 365, Safir 500, Dijamant 1000. Avatar prikazuje trenutni bedž; svi osvojeni bedževi ostaju na profilu.';

  @override
  String get streakRuleCount =>
      'Niz broji završene treninge sa bar jednom upisanom serijom, a ne dane.';

  @override
  String get streakRuleFreezes =>
      'Sačuvano zamrzavanje se koristi automatski umesto da izgubiš niz.';

  @override
  String get streakRuleLate =>
      'Zaboravio si da upišeš? Imaš vremena do kraja sledećeg dana.';

  @override
  String get streakRulePlanned =>
      'Planirani treninzi moraju biti odrađeni tog dana. Preskakanje ili propuštanje prekida niz.';

  @override
  String get streakRuleTarget =>
      'U nedeljama bez plana, ispuni nedeljni cilj. Nedelja u kojoj počinješ se računa srazmerno.';

  @override
  String get streakRulesTitle => 'Kako nizovi funkcionišu';

  @override
  String get streakSettingsTitle => 'Podešavanja niza';

  @override
  String get streakShowOnBoards => 'Prikaži me na tabelama teretane';

  @override
  String get streakShowOnBoardsHelp =>
      'Članovi tvojih teretana vide tvoj niz i plasman.';

  @override
  String streakSkipBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Preskakanje troši jedno od tvojih $count zamrzavanja da sačuva niz.',
      one: 'Preskakanje troši tvoje zamrzavanje da sačuva niz.',
      zero: 'Preskakanje planiranog treninga prekida tvoj niz.',
    );
    return '$_temp0';
  }

  @override
  String get streakSkipConfirm => 'Ipak preskoči';

  @override
  String get streakSkipTitle => 'Preskočiti ovaj trening?';

  @override
  String get streakTargetHelp =>
      'U nedeljama bez planiranih treninga, ovoliko treninga održava tvoj niz.';

  @override
  String get streakTargetLabel => 'Nedeljni cilj';

  @override
  String get streakTargetLess => 'Manje';

  @override
  String get streakTargetMore => 'Više';

  @override
  String streakTargetValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga nedeljno',
      few: '$count treninga nedeljno',
      one: '$count trening nedeljno',
    );
    return '$_temp0';
  }

  @override
  String get streakThisWeek => 'Ove nedelje';

  @override
  String get streakTierBronze => 'Bronza';

  @override
  String get streakTierDiamond => 'Dijamant';

  @override
  String get streakTierEmerald => 'Smaragd';

  @override
  String get streakTierGold => 'Zlato';

  @override
  String get streakTierRuby => 'Rubin';

  @override
  String get streakTierSapphire => 'Safir';

  @override
  String get streakTierSilver => 'Srebro';

  @override
  String get streakTitle => 'Niz treninga';

  @override
  String streakToGo(int count, int at) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count treninga do $at',
      few: 'Još $count treninga do $at',
      one: 'Još $count trening do $at',
    );
    return '$_temp0';
  }

  @override
  String get streakWeekPlannedDone =>
      'Svi planirani treninzi su odrađeni. Savršena nedelja!';

  @override
  String streakWeekPlannedLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ostalo je $count planiranih treninga',
      few: 'Ostala su $count planirana treninga',
      one: 'Ostao je $count planirani trening',
    );
    return '$_temp0';
  }

  @override
  String streakWeekTargetDone(int done) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done treninga, cilj ispunjen',
      few: '$done treninga, cilj ispunjen',
      one: '$done trening, cilj ispunjen',
    );
    return '$_temp0';
  }

  @override
  String streakWeekTargetLeft(int done, int required) {
    return '$done od $required treninga';
  }

  @override
  String streakWorkoutsInARow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'treninga zaredom',
      few: 'treninga zaredom',
      one: 'trening zaredom',
    );
    return '$_temp0';
  }

  @override
  String get tagsDone => 'Gotovo';

  @override
  String get tagsDragHint =>
      'Prevuci ime da ga pomeriš, dodirni fotografiju da označiš još nekog';

  @override
  String get tagsKindGym => 'Teretana';

  @override
  String get tagsKindProduct => 'Proizvod';

  @override
  String get tagsKindShop => 'Prodavnica';

  @override
  String tagsLimit(int count) {
    return 'Najviše $count osoba po fotografiji';
  }

  @override
  String get tagsNoPeople => 'Nema pronađenih osoba';

  @override
  String get tagsNoTagged => 'Još nema objava sa oznakama';

  @override
  String get tagsNoTaggedMe =>
      'Kada te neko označi na fotografiji ili te pomene, objave će se pojaviti ovde.';

  @override
  String tagsOpenFailed(String name) {
    return 'Nije moguće otvoriti $name';
  }

  @override
  String get tagsRemoveMe => 'Ukloni me iz ove objave';

  @override
  String get tagsRemoveMeBody =>
      'Više nećeš biti označen na fotografijama ove objave i ona se neće prikazivati na kartici Označeno na tvom profilu.';

  @override
  String get tagsRemoveMeTitle => 'Da li želiš da se ukloniš?';

  @override
  String tagsRemovePerson(String name) {
    return 'Ukloni $name';
  }

  @override
  String get tagsRemovedMe => 'Uklonjen si iz ove objave';

  @override
  String get tagsSaved => 'Oznake su ažurirane';

  @override
  String get tagsSearchPeople => 'Pretraži ljude';

  @override
  String get tagsTabTagged => 'Označeno';

  @override
  String tagsTaggedPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Označeno $count osoba',
      few: 'Označene $count osobe',
      one: 'Označena 1 osoba',
    );
    return '$_temp0';
  }

  @override
  String get tagsTapToTag => 'Dodirni fotografiju da označiš ljude';

  @override
  String get tagsTitle => 'Označi ljude';

  @override
  String tagsTitleOf(int index, int count) {
    return 'Označi ljude · $index/$count';
  }

  @override
  String get todayAllDone => 'Sve je gotovo za danas';

  @override
  String get todayAllDoneHint =>
      'Odlično. Odmori se ili ubaci još jedan trening.';

  @override
  String get todayCalories => 'Kalorije';

  @override
  String get todayCarbShort => 'U';

  @override
  String todayClassWith(String trainer) {
    return 'sa $trainer';
  }

  @override
  String get todayEntryDone => 'Gotovo';

  @override
  String get todayEntrySkipped => 'Preskočeno';

  @override
  String get todayFatShort => 'M';

  @override
  String get todayFreeDay => 'Slobodan dan';

  @override
  String get todayFreeDayHint =>
      'Danas ništa nije planirano. Ipak ti se vežba?';

  @override
  String todayGreetingAfternoon(String name) {
    return 'Dobar dan, $name';
  }

  @override
  String todayGreetingEvening(String name) {
    return 'Dobro veče, $name';
  }

  @override
  String todayGreetingMorning(String name) {
    return 'Dobro jutro, $name';
  }

  @override
  String get todayKcalLogged => 'kcal upisano';

  @override
  String todayKcalOf(int target) {
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return 'od $targetString kcal';
  }

  @override
  String todayKcalSemantics(int eaten) {
    return 'Kalorije danas: $eaten kcal';
  }

  @override
  String todayKcalTargetSemantics(int eaten, int target) {
    return 'Kalorije danas: $eaten od $target kcal';
  }

  @override
  String get todayNextClass => 'Sledeći čas';

  @override
  String get todayOpenDiary => 'Otvori dnevnik ishrane';

  @override
  String get todayProteinShort => 'P';

  @override
  String get todayShortcuts => 'Prečice';

  @override
  String get todayStartAnother => 'Započni još jedan';

  @override
  String get todayStartAnyway => 'Ipak započni trening';

  @override
  String todayStartFailed(String error) {
    return 'Trening nije započet: $error';
  }

  @override
  String get todayStartWorkout => 'Započni trening';

  @override
  String get todayTomorrow => 'Sutra';

  @override
  String get todayTraining => 'Današnji trening';

  @override
  String get todayWaitlisted => 'Lista čekanja';

  @override
  String get todayWeight => 'Težina';

  @override
  String todayWeightChange(String change) {
    return '$change za 30 dana';
  }

  @override
  String get todayWeightOne => 'Tvoje prvo merenje';

  @override
  String get todayWeightSteady => 'Stabilna poslednjih 30 dana';

  @override
  String get todayWeightTrend => 'Kretanje težine u poslednjih 30 dana';

  @override
  String get todayWorkoutFallback => 'Trening';

  @override
  String todayWorkoutWhen(String time, int minutes) {
    return '$time · $minutes min';
  }

  @override
  String get trainerClassesPickerCustomer => 'Klijent';

  @override
  String get trainerClassesPickerCustomerPending => 'Poziv na čekanju';

  @override
  String get trainerClassesPickerEmpty =>
      'Nema nikoga. Možeš da dodaš svoje pratioce, članove teretana u kojima treniraš i svoje klijente.';

  @override
  String get trainerClassesPickerFollower => 'Prati te';

  @override
  String get trainerClassesPickerMember => 'Član';

  @override
  String get trainerClassesPickerSearch =>
      'Pretraži po imenu ili korisničkom imenu';

  @override
  String get trainerClassesTabCalendar => 'Kalendar';

  @override
  String get trainerClassesTabClasses => 'Časovi';

  @override
  String get trainerClassesTabCustomers => 'Klijenti';

  @override
  String get trainingAssignAction => 'Dodeli';

  @override
  String trainingAssignAssignedOn(String date) {
    return 'Dodeljeno $date';
  }

  @override
  String get trainingAssignClearDates => 'Obriši datume';

  @override
  String trainingAssignConfirm(String routine, String name) {
    return 'Dodeliti program „$routine“ članu $name?';
  }

  @override
  String trainingAssignConfirmSelf(String routine) {
    return 'Dodeliti program „$routine“ sebi?';
  }

  @override
  String get trainingAssignDialogTitle => 'Dodeli program';

  @override
  String trainingAssignDone(String routine, String name) {
    return 'Program „$routine“ je dodeljen članu $name';
  }

  @override
  String trainingAssignDoneSelf(String routine) {
    return 'Program „$routine“ je dodeljen tebi';
  }

  @override
  String get trainingAssignEnd => 'Kraj';

  @override
  String trainingAssignEnds(String date) {
    return 'Završava se $date';
  }

  @override
  String get trainingAssignNoRoutines => 'Nema pronađenih programa';

  @override
  String get trainingAssignNoteHint =>
      'npr. Fokus na tehniku, 3 treninga nedeljno';

  @override
  String get trainingAssignNoteLabel => 'Napomena (opciono)';

  @override
  String trainingAssignPickerTitle(String routine) {
    return 'Kome dodeliti „$routine“?';
  }

  @override
  String get trainingAssignRemoveAction => 'Ukloni';

  @override
  String trainingAssignRemoveBody(String routine) {
    return 'Program „$routine“ više neće biti dodeljen.';
  }

  @override
  String trainingAssignRemoveBodyUser(String routine, String name) {
    return 'Program „$routine“ više neće biti dodeljen članu $name.';
  }

  @override
  String get trainingAssignRemoveTitle => 'Ukloniti dodelu?';

  @override
  String get trainingAssignRemoveTooltip => 'Ukloni dodelu';

  @override
  String get trainingAssignSearchRoutinesHint => 'Pretraži programe…';

  @override
  String get trainingAssignStart => 'Početak';

  @override
  String trainingAssignStarts(String date) {
    return 'Počinje $date';
  }

  @override
  String get trainingBookingAttended => 'Prisustvovao/la';

  @override
  String get trainingBookingBooked => 'Rezervisano';

  @override
  String get trainingBookingCancelled => 'Otkazano';

  @override
  String get trainingBookingNoShow => 'Nije došao/la';

  @override
  String get trainingBookingWaitlisted => 'Na listi čekanja';

  @override
  String get trainingChartDefaultSeries => 'Napredak';

  @override
  String get trainingChartNoData => 'Nema podataka za ovaj period';

  @override
  String trainingChartSummary(String series, String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tačaka',
      few: '$count tačke',
      one: '$count tačka',
    );
    return 'Grafikon: $series, $_temp0, poslednja vrednost $value';
  }

  @override
  String get trainingClassAbout => 'O času';

  @override
  String get trainingClassAdd => 'Dodaj';

  @override
  String get trainingClassAddPeople => 'Dodaj osobe';

  @override
  String get trainingClassAddPeopleEmpty =>
      'Nema nikoga. Osoba mora biti član ove teretane ili da te prati.';

  @override
  String get trainingClassAddPeopleHint =>
      'Članovi ove teretane i osobe koje te prate.';

  @override
  String get trainingClassAddPeopleSearch =>
      'Pretraži po imenu ili korisničkom imenu';

  @override
  String trainingClassAddedPerson(String name) {
    return 'Dodato: $name';
  }

  @override
  String trainingClassAddedToWaitlist(String name) {
    return 'Na listi čekanja: $name';
  }

  @override
  String get trainingClassApplyToSeries => 'Primeni na ovaj i buduće časove';

  @override
  String get trainingClassApplyToSeriesOff => 'Menja se samo ovaj čas';

  @override
  String get trainingClassApplyToSeriesOn =>
      'Izmene važe za sve kasnije časove u ovoj nedeljnoj seriji';

  @override
  String trainingClassAttendedOf(int attended, int total) {
    return 'Prisutno $attended/$total';
  }

  @override
  String get trainingClassAttendedUndo =>
      'Prisustvovao/la (dodirni da poništiš)';

  @override
  String get trainingClassBook => 'Rezerviši';

  @override
  String trainingClassBookedAt(String when) {
    return 'Rezervisano $when';
  }

  @override
  String trainingClassBookedFor(String title) {
    return 'Rezervisao/la si mesto na času $title';
  }

  @override
  String trainingClassBookedOf(int booked, int capacity) {
    return 'Rezervisano $booked/$capacity';
  }

  @override
  String get trainingClassBookingCancelled => 'Rezervacija je otkazana';

  @override
  String get trainingClassCancelBooking => 'Otkaži rezervaciju';

  @override
  String trainingClassCancelBookingMessage(String title) {
    return 'Tvoje mesto na času $title dobiće sledeća osoba sa liste čekanja.';
  }

  @override
  String get trainingClassCancelBookingQuestion => 'Otkazati rezervaciju?';

  @override
  String get trainingClassCancelClass => 'Otkaži čas';

  @override
  String trainingClassCancelNotifyPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count osoba sa rezervacijom ili na listi čekanja biće obavešteno.',
      few: '$count osobe sa rezervacijom ili na listi čekanja biće obaveštene.',
      one: '$count osoba sa rezervacijom ili na listi čekanja biće obaveštena.',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassCancelQuestion => 'Otkazati čas?';

  @override
  String get trainingClassCancelThisAndFuture =>
      'Otkaži ovaj i sve buduće časove';

  @override
  String get trainingClassCancelThisOnly => 'Otkaži samo ovaj čas';

  @override
  String get trainingClassCancelled => 'Otkazano';

  @override
  String get trainingClassCapacity => 'Popunjenost';

  @override
  String trainingClassCapacityBelowBooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Već je rezervisalo $count osoba',
      few: 'Već su rezervisale $count osobe',
      one: 'Već je rezervisala $count osoba',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassCapacityHelper => 'Ostali idu na listu čekanja';

  @override
  String get trainingClassCapacityMax => 'To je mnogo ljudi — najviše 500';

  @override
  String get trainingClassCapacityMin => 'Unesi najmanje 1';

  @override
  String get trainingClassClassCancelled => 'Čas je otkazan';

  @override
  String get trainingClassClasses => 'Grupni treninzi';

  @override
  String get trainingClassClassesCancelled => 'Časovi su otkazani';

  @override
  String trainingClassCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count časova',
      few: '$count časa',
      one: '$count čas',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassCreate => 'Napravi čas';

  @override
  String get trainingClassCreateOne => 'Napravi čas';

  @override
  String get trainingClassCreated => 'Čas je napravljen';

  @override
  String get trainingClassCurrentTrainer => 'Trenutni trener';

  @override
  String get trainingClassDescriptionOptional => 'Opis (opciono)';

  @override
  String get trainingClassDuration => 'Trajanje';

  @override
  String get trainingClassEdit => 'Izmeni čas';

  @override
  String get trainingClassEnded => 'Ovaj čas je završen.';

  @override
  String trainingClassEndsAt(String time) {
    return 'Završava se u $time';
  }

  @override
  String get trainingClassFull => 'Popunjeno';

  @override
  String trainingClassFullWaiting(int count) {
    return 'Popunjeno · $count čeka';
  }

  @override
  String get trainingClassGym => 'Teretana';

  @override
  String get trainingClassInProgress => 'Ovaj čas je u toku.';

  @override
  String get trainingClassJoinWaitlist => 'Na listu čekanja';

  @override
  String get trainingClassKeep => 'Zadrži';

  @override
  String get trainingClassKeepClass => 'Zadrži čas';

  @override
  String get trainingClassLeaveWaitlist => 'Napusti listu čekanja';

  @override
  String trainingClassLeaveWaitlistMessage(String title) {
    return 'Izgubićeš svoje mesto na listi čekanja za $title.';
  }

  @override
  String get trainingClassLeaveWaitlistQuestion => 'Napustiti listu čekanja?';

  @override
  String get trainingClassLocationHint => 'npr. Sala A';

  @override
  String get trainingClassLocationOptional => 'Lokacija (opciono)';

  @override
  String get trainingClassMarkAttended => 'Označi prisustvo';

  @override
  String get trainingClassMarkNoShow => 'Označi da nije došao/la';

  @override
  String get trainingClassMember => 'Član';

  @override
  String get trainingClassMore => 'Još';

  @override
  String get trainingClassMyClasses => 'Moji časovi';

  @override
  String trainingClassNameYou(String name) {
    return '$name (ti)';
  }

  @override
  String get trainingClassNew => 'Novi čas';

  @override
  String get trainingClassNoBookingsYet => 'Još niko nije rezervisao';

  @override
  String get trainingClassNoGyms => 'Nema teretana za zakazivanje';

  @override
  String get trainingClassNoGymsMessage =>
      'Časove možeš da praviš u teretanama u kojima si trener, zaposleni ili vlasnik.';

  @override
  String get trainingClassNoPast => 'Nema prošlih časova';

  @override
  String trainingClassNoPastMessage(int days) {
    return 'Ovde se prikazuju časovi koje si držao/la u poslednjih $days dana.';
  }

  @override
  String get trainingClassNoShowUndo => 'Nije došao/la (dodirni da poništiš)';

  @override
  String get trainingClassNoTrainer => 'Bez trenera';

  @override
  String get trainingClassNoUpcoming => 'Nema predstojećih časova';

  @override
  String get trainingClassNoUpcomingMessage =>
      'Zakaži jednokratni čas ili nedeljnu seriju i članovi će moći da rezervišu.';

  @override
  String get trainingClassNobodyBooked => 'Još niko nije rezervisao.';

  @override
  String get trainingClassNoneThisWeek => 'Nema časova ove nedelje';

  @override
  String get trainingClassNoneThisWeekCreate =>
      'Napravi čas ili nedeljnu seriju časova koje članovi mogu da rezervišu.';

  @override
  String get trainingClassNoneThisWeekMessage =>
      'Za ovu nedelju još ništa nije zakazano.';

  @override
  String get trainingClassNotSignedIn => 'Nisi prijavljen/a';

  @override
  String get trainingClassNotifyOnChange =>
      'Oni koji su rezervisali biće obavešteni ako se promeni vreme ili lokacija.';

  @override
  String get trainingClassOneOff => 'Jednokratni čas';

  @override
  String get trainingClassPast => 'Prošli';

  @override
  String get trainingClassPersonFollower => 'Prati te';

  @override
  String get trainingClassPersonMember => 'Član';

  @override
  String get trainingClassRemove => 'Ukloni';

  @override
  String get trainingClassRemoveBookedMessage =>
      'Mesto će dobiti sledeća osoba sa liste čekanja.';

  @override
  String get trainingClassRemoveFromClass => 'Ukloni sa časa';

  @override
  String trainingClassRemoveQuestion(String name) {
    return 'Ukloniti: $name?';
  }

  @override
  String get trainingClassRemoveWaitlistMessage =>
      'Biće uklonjen/a sa liste čekanja.';

  @override
  String trainingClassRepeatSummary(String weekday, int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks nedelja',
      few: '$weeks nedelje',
      one: '$weeks nedelje',
    );
    return 'Svake nedelje ($weekday) tokom $_temp0';
  }

  @override
  String get trainingClassRepeatWeekly => 'Ponavljaj svake nedelje';

  @override
  String get trainingClassRoster => 'Spisak polaznika';

  @override
  String get trainingClassSaveChanges => 'Sačuvaj izmene';

  @override
  String get trainingClassSpots => 'Mesta';

  @override
  String trainingClassSpotsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count mesta',
      few: 'Još $count mesta',
      one: 'Još $count mesto',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassStartInFuture => 'Izaberi vreme početka u budućnosti';

  @override
  String get trainingClassTitle => 'Čas';

  @override
  String get trainingClassTitleHint => 'npr. Jutarnji HIIT';

  @override
  String get trainingClassTitleLabel => 'Naziv';

  @override
  String get trainingClassTitleRequired => 'Unesi naziv časa';

  @override
  String get trainingClassUpcoming => 'Predstojeći';

  @override
  String trainingClassUpcomingCount(int count) {
    return 'Predstojeći ($count)';
  }

  @override
  String get trainingClassUpdated => 'Čas je izmenjen';

  @override
  String trainingClassWaitlistCount(int count) {
    return 'Lista čekanja ($count)';
  }

  @override
  String trainingClassWaitlistJoined(int position) {
    return 'Čas je popunjen. Ti si #$position na listi čekanja.';
  }

  @override
  String get trainingClassWaitlistJoinedNoPosition =>
      'Čas je popunjen. Na listi čekanja si.';

  @override
  String trainingClassWaitlistPosition(int position) {
    return '#$position na listi čekanja';
  }

  @override
  String trainingClassWaitlistedPosition(int position) {
    return 'Lista čekanja #$position';
  }

  @override
  String get trainingClassWasCancelled => 'Ovaj čas je otkazan';

  @override
  String get trainingClassWeekly => 'Nedeljni čas';

  @override
  String trainingClassWeeklyCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Napravljeno je $count nedeljnih časova',
      few: 'Napravljena su $count nedeljna časa',
      one: 'Napravljen je $count nedeljni čas',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassWeeklySeries => 'Deo nedeljne serije časova';

  @override
  String get trainingClassWeeks => 'Nedelje';

  @override
  String trainingClassWeeksValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nedelja',
      few: '$count nedelje',
      one: '$count nedelja',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassWhen => 'Kada';

  @override
  String get trainingClassYou => 'Ti';

  @override
  String get trainingCoachChooseMember => 'Izaberi člana';

  @override
  String get trainingCoachMyself => 'Ja';

  @override
  String get trainingCoachNoMatches => 'Nijedan član ne odgovara pretrazi';

  @override
  String get trainingCoachNoMembers =>
      'Još nemaš članove koje treniraš. Ovde se prikazuju članovi teretana u kojima radiš ili treniraš.';

  @override
  String get trainingCoachNotSignedIn => 'Nisi prijavljen';

  @override
  String get trainingCoachSearchHint => 'Pretraži članove…';

  @override
  String get trainingCoachYou => 'ti';

  @override
  String trainingDropCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dropova',
      few: '$count dropa',
      one: '$count drop',
    );
    return '$_temp0';
  }

  @override
  String get trainingExerciseAddPhoto => 'Dodaj fotografiju vežbe';

  @override
  String get trainingExerciseAllMuscles => 'Svi mišići';

  @override
  String trainingExerciseAlternating(String name) {
    return '$name (naizmenično)';
  }

  @override
  String get trainingExerciseClearFilter => 'Ukloni filter';

  @override
  String get trainingExerciseDeleteTitle => 'Obrisati vežbu?';

  @override
  String get trainingExerciseDone => 'Gotovo';

  @override
  String get trainingExerciseEditTitle => 'Izmeni vežbu';

  @override
  String get trainingExerciseFallbackName => 'Vežba';

  @override
  String trainingExerciseFilterActiveTooltip(String muscle) {
    return 'Filtriraj po mišiću (trenutno: $muscle)';
  }

  @override
  String get trainingExerciseFilterTitle => 'Filtriraj po mišiću';

  @override
  String get trainingExerciseFilterTooltip => 'Filtriraj po mišiću';

  @override
  String get trainingExerciseMyPrivate => 'Moje privatne';

  @override
  String get trainingExerciseNameLabel => 'Naziv vežbe *';

  @override
  String get trainingExerciseNewTitle => 'Nova vežba';

  @override
  String get trainingExerciseNoPrivate => 'Nemaš privatnih vežbi';

  @override
  String get trainingExerciseNoneFound => 'Nema pronađenih vežbi';

  @override
  String trainingExercisePhoto(String name) {
    return 'Fotografija: $name';
  }

  @override
  String get trainingExercisePrimaryMuscles => 'Primarni mišići';

  @override
  String get trainingExerciseSearchHint => 'Pretraži vežbe…';

  @override
  String get trainingExerciseSecondaryMuscles => 'Sekundarni mišići';

  @override
  String get trainingExerciseTapToSelect => 'Dodirni za izbor';

  @override
  String get trainingExerciseTargetMuscles => 'Ciljni mišići';

  @override
  String get trainingExerciseTitle => 'Vežbe';

  @override
  String get trainingExerciseVideo => 'Video';

  @override
  String get trainingExerciseVideoUrl => 'Link do videa';

  @override
  String get trainingLogBodyweightHint => 'Prazno = telesna težina';

  @override
  String get trainingLogChooseExercise => 'Dodirni da izabereš vežbu';

  @override
  String trainingLogCouldNotLogSet(String error) {
    return 'Serija nije zabeležena: $error';
  }

  @override
  String get trainingLogCouldNotStart => 'Pokretanje nije uspelo';

  @override
  String get trainingLogDiscard => 'Odbaci';

  @override
  String trainingLogElapsed(String time) {
    return 'Proteklo vreme $time';
  }

  @override
  String get trainingLogEnterReps => 'Unesi broj ponavljanja';

  @override
  String trainingLogEstimated1rm(String weight) {
    return 'Procenjeni 1RM ≈ $weight';
  }

  @override
  String get trainingLogExercise => 'Vežba';

  @override
  String get trainingLogFinish => 'Završi';

  @override
  String get trainingLogFinishMessage =>
      'Ovim se beleži vreme završetka treninga.';

  @override
  String trainingLogFinishMessageClient(String name) {
    return 'Ovim se beleži vreme završetka treninga za $name.';
  }

  @override
  String get trainingLogFinishMessageOffline =>
      'Ovim se beleži vreme završetka treninga. Serije sačuvane oflajn sinhronizovaće se kad ponovo budeš onlajn.';

  @override
  String get trainingLogFinishTitle => 'Završiti trening?';

  @override
  String get trainingLogFirstSetHint => 'Dodirni dole da zabeležiš prvu seriju';

  @override
  String get trainingLogKeepGoing => 'Nastavi';

  @override
  String get trainingLogLeave => 'Napusti';

  @override
  String get trainingLogLeaveMessage =>
      'Ostaje u toku sa upisanim serijama. Nastavi ga iz Treninga kad god želiš ili ga odbaci.';

  @override
  String get trainingLogLeaveMessageEmpty =>
      'Još ništa nije upisano. Ostavi ga otvorenog da nastaviš kasnije iz Treninga ili ga odbaci.';

  @override
  String get trainingLogLeaveTitle => 'Napustiti ovaj trening?';

  @override
  String get trainingLogLog => 'Zabeleži';

  @override
  String get trainingLogLogASet => 'Zabeleži seriju';

  @override
  String get trainingLogLogSet => 'Zabeleži seriju';

  @override
  String get trainingLogLogged => 'Zabeleženo';

  @override
  String trainingLogNewPr(String exercise) {
    return 'Novi PR! $exercise';
  }

  @override
  String get trainingLogNewPrShort => 'Novi PR';

  @override
  String trainingLogNewPrWithE1rm(String exercise, String weight) {
    return 'Novi PR! $exercise — e1RM $weight';
  }

  @override
  String get trainingLogOfflineSaved =>
      'Sačuvano oflajn — sinhronizovaće se kad ponovo budeš onlajn';

  @override
  String get trainingLogPending => 'Na čekanju';

  @override
  String get trainingLogPendingSync => 'Čeka sinhronizaciju';

  @override
  String get trainingLogPickExercise => 'Prvo izaberi vežbu';

  @override
  String get trainingLogPlateTooltip => 'Kalkulator tegova i zagrevanje';

  @override
  String get trainingLogRepType => 'Tip ponavljanja';

  @override
  String get trainingLogSavedOfflineTooltip =>
      'Sačuvano oflajn — biće sinhronizovano';

  @override
  String trainingLogSetHeader(int number, String type) {
    return 'Serija $number · $type';
  }

  @override
  String trainingLogSetHeaderWithRest(int number, String type, String rest) {
    return 'Serija $number · $type · odmor $rest';
  }

  @override
  String get trainingLogStartRest => 'Pokreni tajmer odmora';

  @override
  String get trainingLogStarting => 'Pokrećem trening…';

  @override
  String get trainingLogWeight => 'Težina';

  @override
  String get trainingMeasureAdd => 'Dodaj';

  @override
  String get trainingMeasureBodyFatOptional => 'Procenat masti (opciono)';

  @override
  String trainingMeasureBodyFatValue(String value) {
    return '$value % masti';
  }

  @override
  String get trainingMeasureBodyWeight => 'Telesna težina';

  @override
  String trainingMeasureChangeSince(String change, String date) {
    return '$change od $date';
  }

  @override
  String trainingMeasureDateLabel(String date) {
    return 'Datum: $date';
  }

  @override
  String trainingMeasureDeleteMessage(String date) {
    return 'Unos od $date biće uklonjen.';
  }

  @override
  String get trainingMeasureDeleteTitle => 'Obrisati merenje?';

  @override
  String get trainingMeasureDeleteTooltip => 'Obriši merenje';

  @override
  String get trainingMeasureEditTitle => 'Izmeni merenje';

  @override
  String get trainingMeasureEmptyMessageOther => 'Još ništa nije zabeleženo.';

  @override
  String get trainingMeasureEmptyMessageOwn =>
      'Redovno beleži telesnu težinu da bi ovde video/la trend.';

  @override
  String get trainingMeasureEmptyTitle => 'Još nema merenja';

  @override
  String get trainingMeasureInvalidNumbers => 'Unesi ispravne brojeve';

  @override
  String get trainingMeasureLogAction => 'Zabeleži merenje';

  @override
  String get trainingMeasureLogHeading => 'Dnevnik';

  @override
  String get trainingMeasureNeedValue => 'Unesi težinu ili procenat masti';

  @override
  String get trainingMeasureNoteOptional => 'Beleška (opciono)';

  @override
  String get trainingMemberAssign => 'Dodeli';

  @override
  String get trainingMemberAssignMealPlan => 'Dodeli plan ishrane';

  @override
  String get trainingMemberAssignRoutine => 'Dodeli program';

  @override
  String trainingMemberAssignedBy(String name) {
    return 'Dodelio/la: $name';
  }

  @override
  String get trainingMemberAssignedByAnotherCoach => 'Dodelio drugi trener';

  @override
  String get trainingMemberAssignedByYou => 'Dodelio/la si ti';

  @override
  String get trainingMemberFoodDiary => 'Dnevnik ishrane';

  @override
  String get trainingMemberFoodDiarySubtitle => 'Obroci i makroi';

  @override
  String get trainingMemberMealPlans => 'Planovi ishrane';

  @override
  String get trainingMemberNoMealPlans => 'Nema dodeljenih planova ishrane';

  @override
  String get trainingMemberNoRoutines => 'Nema dodeljenih programa';

  @override
  String get trainingMemberNoSessions => 'Još nema zabeleženih treninga';

  @override
  String get trainingMemberProgramWorkout => 'Trening iz programa';

  @override
  String get trainingMemberProgressSubtitle =>
      'Rekordi, volumen, telesna težina';

  @override
  String get trainingMemberRecentSessions => 'Nedavni treninzi';

  @override
  String get trainingMemberRemove => 'Ukloni';

  @override
  String trainingMemberRemoveAssignmentMessage(String plan, String member) {
    return '„$plan“ više neće biti dodeljen korisniku $member.';
  }

  @override
  String get trainingMemberRemoveAssignmentTitle => 'Ukloniti dodelu?';

  @override
  String get trainingMemberRoutines => 'Programi';

  @override
  String get trainingMemberSelfAssigned => 'Samostalno dodeljeno';

  @override
  String get trainingMuscleAbsLower => 'Donji trbušnjaci';

  @override
  String get trainingMuscleAbsObliques => 'Kosi trbušnjaci';

  @override
  String get trainingMuscleAbsUpper => 'Gornji trbušnjaci';

  @override
  String get trainingMuscleBackAll => 'Leđa';

  @override
  String get trainingMuscleBackLats => 'Latisimus';

  @override
  String get trainingMuscleBackLower => 'Donja leđa';

  @override
  String get trainingMuscleBackMid => 'Srednja leđa';

  @override
  String get trainingMuscleBackRhomboids => 'Romboidi';

  @override
  String get trainingMuscleBackTraps => 'Trapez';

  @override
  String get trainingMuscleBackUpper => 'Gornja leđa';

  @override
  String get trainingMuscleBiceps => 'Biceps';

  @override
  String get trainingMuscleCalves => 'Listovi';

  @override
  String get trainingMuscleChestAll => 'Grudi';

  @override
  String get trainingMuscleChestLower => 'Donje grudi';

  @override
  String get trainingMuscleChestUpper => 'Gornje grudi';

  @override
  String get trainingMuscleDeltsAll => 'Ramena';

  @override
  String get trainingMuscleDeltsFront => 'Prednje rame';

  @override
  String get trainingMuscleDeltsMedial => 'Bočno rame';

  @override
  String get trainingMuscleDeltsRear => 'Zadnje rame';

  @override
  String get trainingMuscleForearmsAll => 'Podlaktice';

  @override
  String get trainingMuscleForearmsBottom => 'Podlaktice (donja strana)';

  @override
  String get trainingMuscleForearmsTop => 'Podlaktice (gornja strana)';

  @override
  String get trainingMuscleGlutesAll => 'Gluteus';

  @override
  String get trainingMuscleGlutesMaximus => 'Veliki gluteus';

  @override
  String get trainingMuscleGlutesMedius => 'Srednji gluteus';

  @override
  String get trainingMuscleGlutesMinimus => 'Mali gluteus';

  @override
  String get trainingMuscleHamstrings => 'Zadnja loža';

  @override
  String get trainingMuscleMapLabel => 'Dijagram mišića';

  @override
  String get trainingMuscleMapLegendSecondary => 'Sekundarni';

  @override
  String get trainingMuscleMapLegendTarget => 'Ciljni';

  @override
  String get trainingMuscleMapNone => 'Nijedan mišić nije označen';

  @override
  String trainingMuscleMapPrimary(String muscles) {
    return 'Primarni: $muscles';
  }

  @override
  String trainingMuscleMapSecondary(String muscles) {
    return 'Sekundarni: $muscles';
  }

  @override
  String get trainingMuscleNeck => 'Vrat';

  @override
  String get trainingMuscleQuadsAll => 'Kvadriceps';

  @override
  String get trainingMuscleQuadsLateral => 'Spoljašnji kvadriceps';

  @override
  String get trainingMuscleQuadsMedial => 'Unutrašnji kvadriceps';

  @override
  String get trainingMuscleTricepsAll => 'Triceps';

  @override
  String get trainingMuscleTricepsLateral => 'Bočna glava tricepsa';

  @override
  String get trainingMuscleTricepsLong => 'Duga glava tricepsa';

  @override
  String get trainingMuscleTricepsMedial => 'Medijalna glava tricepsa';

  @override
  String get trainingPlanAddCoverPhoto => 'Dodaj naslovnu fotografiju';

  @override
  String get trainingPlanAddDrop => 'Dodaj drop';

  @override
  String get trainingPlanAddExerciseToSuperset => 'Dodaj vežbu u superseriju';

  @override
  String get trainingPlanAddSet => 'Dodaj seriju';

  @override
  String get trainingPlanAlternating => 'Naizmenično';

  @override
  String get trainingPlanAlternatingShort => 'Naizm.';

  @override
  String get trainingPlanCollapse => 'Skupi';

  @override
  String trainingPlanDeleteBody(String name) {
    return 'Trajno obrisati „$name“?';
  }

  @override
  String get trainingPlanDeleteTitle => 'Obrisati trening?';

  @override
  String get trainingPlanDescriptionLabel => 'Opis';

  @override
  String trainingPlanDropLine(int number, String details) {
    return 'Drop $number: $details';
  }

  @override
  String trainingPlanDropNumber(int number) {
    return 'Drop $number';
  }

  @override
  String get trainingPlanEditTitle => 'Izmeni trening';

  @override
  String get trainingPlanExpand => 'Proširi';

  @override
  String get trainingPlanMakeDropset => 'Napravi drop set';

  @override
  String get trainingPlanMusclesTrained => 'Mišići koji se treniraju';

  @override
  String get trainingPlanNameLabel => 'Naziv treninga *';

  @override
  String get trainingPlanNotes => 'Beleške';

  @override
  String get trainingPlanPickExercise => 'Izaberi vežbu';

  @override
  String get trainingPlanProgramme => 'Plan treninga';

  @override
  String get trainingPlanPublic => 'Javno';

  @override
  String get trainingPlanPublicSubtitle => 'Vidljivo svim korisnicima';

  @override
  String get trainingPlanRemoveDrop => 'Ukloni drop';

  @override
  String get trainingPlanRemoveExercise => 'Ukloni vežbu';

  @override
  String get trainingPlanRemoveSet => 'Ukloni seriju';

  @override
  String get trainingPlanReorderSet => 'Prevuci za promenu redosleda';

  @override
  String trainingPlanRestSeconds(int seconds) {
    return 'Odmor $seconds s';
  }

  @override
  String get trainingPlanSelectExercise => 'Izaberi vežbu…';

  @override
  String get trainingPlanSets => 'Serije';

  @override
  String get trainingPlanStartSession => 'Započni trening';

  @override
  String trainingPlateAvailable(String plates) {
    return 'Tegovi: $plates';
  }

  @override
  String get trainingPlateBar => 'Šipka';

  @override
  String get trainingPlateEachSide => 'Svaka strana';

  @override
  String get trainingPlateEmptyBar => 'Prazna šipka';

  @override
  String get trainingPlateEnterTarget =>
      'Unesi ciljnu težinu da vidiš tegove za svaku stranu.';

  @override
  String get trainingPlateNoWarmup =>
      'Cilj je jednak ili manji od šipke — tegovi za zagrevanje nisu potrebni.';

  @override
  String trainingPlateNotExact(
    String target,
    String closest,
    String difference,
  ) {
    return '$target ne može da se natovari tačno. Najbliže: $closest ($difference).';
  }

  @override
  String trainingPlatePerSide(String plates) {
    return 'Po strani: $plates';
  }

  @override
  String trainingPlateSuggestedRamp(String weight) {
    return 'Predlog zagrevanja do $weight';
  }

  @override
  String get trainingPlateTargetWeight => 'Ciljna težina';

  @override
  String get trainingPlateTitle => 'Kalkulator tegova';

  @override
  String trainingPlateTotal(String weight) {
    return 'Ukupno $weight';
  }

  @override
  String get trainingPlateWarmup => 'Zagrevanje';

  @override
  String get trainingProgressBestE1rm => 'Najbolji e1RM';

  @override
  String get trainingProgressBestVolume => 'Najveći volumen';

  @override
  String trainingProgressChartE1rm(String unit) {
    return 'Procenjeni 1RM ($unit)';
  }

  @override
  String trainingProgressChartVolume(String unit) {
    return 'Volumen treninga ($unit × ponavljanja)';
  }

  @override
  String trainingProgressChartWeight(String unit) {
    return 'Najteža serija ($unit)';
  }

  @override
  String trainingProgressE1rm(String weight) {
    return 'e1RM $weight';
  }

  @override
  String get trainingProgressEmptyMessage =>
      'Zabeleži trening i ovde će se pojaviti tvoj volumen, niz i lični rekordi.';

  @override
  String get trainingProgressEmptyTitle => 'Još nema zabeleženih treninga';

  @override
  String get trainingProgressExercises => 'Vežbe';

  @override
  String get trainingProgressFilterExercises => 'Filtriraj vežbe…';

  @override
  String get trainingProgressHeaviest => 'Najteže';

  @override
  String get trainingProgressLast30Days => 'poslednjih 30 dana';

  @override
  String trainingProgressLastSession(String when) {
    return 'Poslednji trening: $when';
  }

  @override
  String get trainingProgressMetricE1rm => 'e1RM';

  @override
  String get trainingProgressMetricVolume => 'Volumen';

  @override
  String get trainingProgressMetricWeight => 'Najveća težina';

  @override
  String get trainingProgressNoData => 'Nema podataka';

  @override
  String get trainingProgressNoExercises => 'Još nema zabeleženih vežbi';

  @override
  String get trainingProgressNoExercisesMatch => 'Nijedna vežba ne odgovara';

  @override
  String get trainingProgressNoRecentPrs =>
      'Nema novih ličnih rekorda u poslednjih 30 dana. Nadmaši svoj najbolji procenjeni 1RM na bilo kojoj vežbi da postaviš novi.';

  @override
  String get trainingProgressNoSessionsInRange =>
      'Nema treninga u ovom periodu';

  @override
  String get trainingProgressPersonalRecords => 'Lični rekordi';

  @override
  String get trainingProgressRange1m => '1 mes.';

  @override
  String get trainingProgressRange3m => '3 mes.';

  @override
  String get trainingProgressRange6m => '6 mes.';

  @override
  String get trainingProgressRangeAll => 'Sve';

  @override
  String get trainingProgressRecentPrs => 'Nedavni rekordi';

  @override
  String trainingProgressRepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ponavljanja',
      few: '$count ponavljanja',
      one: '$count ponavljanje',
    );
    return '$_temp0';
  }

  @override
  String get trainingProgressSeriesE1rm => 'Procenjeni 1RM';

  @override
  String get trainingProgressSeriesVolume => 'Volumen treninga';

  @override
  String get trainingProgressSeriesWeight => 'Najteža serija';

  @override
  String trainingProgressSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '$count trening',
    );
    return '$_temp0';
  }

  @override
  String get trainingProgressSessionsHeading => 'Treninzi';

  @override
  String trainingProgressSessionsInRange(String range) {
    return 'Treninzi ($range)';
  }

  @override
  String get trainingProgressStatSessions30d => 'Treninzi · 30 dana';

  @override
  String get trainingProgressStatSessions7d => 'Treninzi · 7 dana';

  @override
  String get trainingProgressStatStreak => 'Nedeljni niz';

  @override
  String get trainingProgressStatVolume30d => 'Volumen · 30 dana';

  @override
  String get trainingProgressStreakDone => 'Trenirao/la si ove nedelje';

  @override
  String get trainingProgressStreakKeep => 'Treniraj ove nedelje da ga zadržiš';

  @override
  String get trainingProgressStreakStart =>
      'Treniraj ove nedelje da ga započneš';

  @override
  String trainingProgressStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ned.',
      few: '$count ned.',
      one: '$count ned.',
    );
    return '$_temp0';
  }

  @override
  String get trainingProgressTabBody => 'Telo';

  @override
  String get trainingProgressTabTraining => 'Trening';

  @override
  String get trainingProgressTitle => 'Napredak';

  @override
  String trainingProgressTopWeight(String weight) {
    return 'Najviše $weight';
  }

  @override
  String trainingProgressTrendSemantics(String value) {
    return 'Trend, poslednja vrednost $value';
  }

  @override
  String get trainingProgressYesterday => 'Juče';

  @override
  String get trainingRepFailureShort => 'Otkaz';

  @override
  String get trainingRepTypeCount => 'Ponavljanja';

  @override
  String get trainingRepTypeFailure => 'Do otkaza';

  @override
  String trainingRepsTimes(int count) {
    return '${count}x';
  }

  @override
  String trainingRestAddSeconds(int seconds) {
    return '+$seconds s';
  }

  @override
  String trainingRestAddSecondsTooltip(int seconds) {
    return 'Dodaj $seconds sekundi';
  }

  @override
  String trainingRestPresetTooltip(String time) {
    return 'Odmor $time';
  }

  @override
  String trainingRestRemaining(String time) {
    return 'Preostalo odmora: $time';
  }

  @override
  String get trainingRestSkip => 'Preskoči';

  @override
  String get trainingRestTitle => 'Odmor';

  @override
  String trainingResumeCardBody(String name, String time) {
    return '$name · počeo u $time';
  }

  @override
  String get trainingResumeCardTitle => 'Trening u toku';

  @override
  String get trainingRoutineAdd => 'Dodaj';

  @override
  String get trainingRoutineDayHint => 'Dan';

  @override
  String get trainingRoutineDeleteTitle => 'Obrisati program?';

  @override
  String get trainingRoutineDeleteTooltip => 'Obriši program';

  @override
  String get trainingRoutineEditTitle => 'Izmeni program';

  @override
  String get trainingRoutineEditTooltip => 'Izmeni program';

  @override
  String get trainingRoutineInvalidNumber => 'Unesi ispravan broj';

  @override
  String get trainingRoutineInvalidWeeks => 'Unesi ispravan broj nedelja';

  @override
  String get trainingRoutineMine => 'Moj';

  @override
  String get trainingRoutineNameLabel => 'Naziv programa *';

  @override
  String get trainingRoutineNoTrainings => 'Još nema dodeljenih treninga';

  @override
  String get trainingRoutineNoTrainingsAdded => 'Još nema dodatih treninga';

  @override
  String get trainingRoutineNumWeeksHint => 'npr. 12';

  @override
  String get trainingRoutineNumWeeksLabel => 'Broj nedelja *';

  @override
  String get trainingRoutinePrivate => 'Privatno';

  @override
  String get trainingRoutineRemoveTraining => 'Ukloni trening';

  @override
  String get trainingRoutineRestDay => 'Dan odmora';

  @override
  String get trainingRoutineSchedule => 'Raspored';

  @override
  String get trainingRoutineScheduleType => 'Tip rasporeda';

  @override
  String get trainingRoutineSearchTrainingsHint => 'Pretraži treninge…';

  @override
  String trainingRoutineTrainingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '$count trening',
    );
    return '$_temp0';
  }

  @override
  String get trainingRoutineTrainingFallback => 'Trening';

  @override
  String trainingRoutineWeek(int week) {
    return 'Nedelja $week';
  }

  @override
  String trainingRoutineWeekShort(int week) {
    return 'Ned. $week';
  }

  @override
  String get trainingRoutineWeekShortHint => 'Ned.';

  @override
  String get trainingScheduleFixedWeeks => 'Fiksne nedelje';

  @override
  String get trainingScheduleHasClasses => 'ima časova';

  @override
  String trainingScheduleHours(int hours) {
    return '$hours h';
  }

  @override
  String trainingScheduleHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String trainingScheduleMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String trainingScheduleNextDay(String range) {
    return '$range (+1 dan)';
  }

  @override
  String get trainingScheduleNextWeek => 'Sledeća nedelja';

  @override
  String get trainingSchedulePreviousWeek => 'Prethodna nedelja';

  @override
  String get trainingScheduleThisWeek => 'Ove nedelje';

  @override
  String get trainingScheduleTitle => 'Raspored';

  @override
  String get trainingScheduleTomorrow => 'Sutra';

  @override
  String get trainingScheduleWildcard => 'Slobodan raspored';

  @override
  String get trainingScheduleYesterday => 'Juče';

  @override
  String get trainingSessionAddDrop => 'Dodaj drop';

  @override
  String get trainingSessionCommentAthlete => 'Sportista';

  @override
  String get trainingSessionCommentCoach => 'Trener';

  @override
  String trainingSessionCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentara',
      few: '$count komentara',
      one: '$count komentar',
    );
    return '$_temp0';
  }

  @override
  String get trainingSessionCommentDeleteMessage =>
      'Ovaj komentar će biti trajno uklonjen.';

  @override
  String get trainingSessionCommentDeleteTitle => 'Obrisati komentar?';

  @override
  String get trainingSessionCommentEditTitle => 'Izmeni komentar';

  @override
  String trainingSessionCommentEdited(String when) {
    return '$when · izmenjeno';
  }

  @override
  String get trainingSessionCommentHint => 'Dodaj komentar…';

  @override
  String get trainingSessionCommentOptions => 'Opcije komentara';

  @override
  String get trainingSessionCommentYou => 'Ti';

  @override
  String get trainingSessionComments => 'Komentari';

  @override
  String get trainingSessionDate => 'Datum';

  @override
  String get trainingSessionDeleteMessage =>
      'Ovaj zapis će biti trajno uklonjen.';

  @override
  String get trainingSessionDeleteSetTooltip => 'Obriši seriju';

  @override
  String get trainingSessionDeleteTitle => 'Obrisati trening?';

  @override
  String get trainingSessionDeleteTooltip => 'Obriši trening';

  @override
  String get trainingSessionDeletedUser => 'Obrisan korisnik';

  @override
  String get trainingSessionDetailTitle => 'Detalji treninga';

  @override
  String trainingSessionDropNumber(int number) {
    return 'Drop $number';
  }

  @override
  String get trainingSessionDuration => 'Trajanje';

  @override
  String trainingSessionDurationSemantics(String duration) {
    return 'Trajanje $duration';
  }

  @override
  String trainingSessionEditSetTitle(String title) {
    return 'Izmeni: $title';
  }

  @override
  String get trainingSessionEditSetTooltip => 'Izmeni seriju';

  @override
  String get trainingSessionFree => 'Slobodan trening';

  @override
  String get trainingSessionInProgress => 'U toku';

  @override
  String get trainingSessionNoComments =>
      'Još nema komentara. Treneri i sportista ovde mogu da ostave povratnu informaciju.';

  @override
  String get trainingSessionNoReps => 'Nema zabeleženih ponavljanja';

  @override
  String get trainingSessionNoSets => 'Nema zabeleženih serija';

  @override
  String get trainingSessionNote => 'Beleška';

  @override
  String get trainingSessionNotes => 'Beleške';

  @override
  String get trainingSessionPlanned => 'Trening po planu';

  @override
  String get trainingSessionRemoveDrop => 'Ukloni drop';

  @override
  String get trainingSessionRepType => 'Tip';

  @override
  String get trainingSessionRepsWholeNumber =>
      'Ponavljanja moraju biti ceo broj';

  @override
  String get trainingSessionResume => 'Nastavi';

  @override
  String get trainingSessionSendComment => 'Pošalji komentar';

  @override
  String get trainingSessionSetDeleteMessage =>
      'Ova zabeležena serija će biti trajno uklonjena.';

  @override
  String get trainingSessionSetDeleteTitle => 'Obrisati seriju?';

  @override
  String trainingSessionSetTitle(int number) {
    return 'Serija $number';
  }

  @override
  String trainingSessionSetTitleWithExercise(int number, String exercise) {
    return 'Serija $number · $exercise';
  }

  @override
  String trainingSessionSetsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zabeleženih serija',
      few: '$count zabeležene serije',
      one: '$count zabeležena serija',
    );
    return '$_temp0';
  }

  @override
  String get trainingSessionTapToEdit => 'Dodirni seriju da je izmeniš.';

  @override
  String trainingSessionTodayAt(String time) {
    return 'Danas $time';
  }

  @override
  String get trainingSessionTrainer => 'Trener';

  @override
  String get trainingSessionWeightNumber => 'Težina mora biti broj';

  @override
  String trainingSessionYesterdayAt(String time) {
    return 'Juče $time';
  }

  @override
  String get trainingSessionsClassesTitle => 'Časovi';

  @override
  String get trainingSessionsEmpty => 'Još nema treninga';

  @override
  String get trainingSessionsEmptyHint => 'Dodirni + da započneš prvi trening';

  @override
  String get trainingSessionsMyProgress => 'Moj napredak';

  @override
  String get trainingSessionsNew => 'Novi trening';

  @override
  String get trainingSessionsNoClasses => 'Još nema časova';

  @override
  String get trainingSessionsNoClassesHint =>
      'Ovde će se pojaviti treninzi koje vodiš za članove';

  @override
  String get trainingSessionsTitle => 'Treninzi';

  @override
  String get trainingSetTypeCircuit => 'Kružni trening';

  @override
  String get trainingSetTypeDropset => 'Drop set';

  @override
  String get trainingSetTypeStandard => 'Klasična serija';

  @override
  String get trainingSetTypeSuperset => 'Superserija';

  @override
  String get trainingShiftAdd => 'Dodaj smenu';

  @override
  String trainingShiftAddOn(String day) {
    return 'Dodaj smenu — $day';
  }

  @override
  String get trainingShiftAddOne => 'Dodaj smenu';

  @override
  String get trainingShiftAdded => 'Smena je dodata';

  @override
  String trainingShiftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count smena',
      few: '$count smene',
      one: '$count smena',
    );
    return '$_temp0';
  }

  @override
  String get trainingShiftDelete => 'Obriši smenu';

  @override
  String trainingShiftDeleteMessage(String name, String day) {
    return 'Smena ($name, $day) biće uklonjena.';
  }

  @override
  String trainingShiftDeleteNotifyMessage(String name, String day) {
    return 'Smena ($name, $day) biće uklonjena i ta osoba će biti obaveštena.';
  }

  @override
  String get trainingShiftDeleteQuestion => 'Obrisati smenu?';

  @override
  String get trainingShiftDeleted => 'Smena je obrisana';

  @override
  String get trainingShiftEdit => 'Izmeni smenu';

  @override
  String trainingShiftEnd(String time) {
    return 'Kraj $time';
  }

  @override
  String trainingShiftEndsNextDay(String duration) {
    return '$duration · završava se sutradan';
  }

  @override
  String get trainingShiftFree =>
      'Slobodan/na si. Nove smene će se pojaviti ovde.';

  @override
  String get trainingShiftLoadFailed => 'Učitavanje smena nije uspelo';

  @override
  String get trainingShiftMyShifts => 'Moje smene';

  @override
  String get trainingShiftNew => 'Nova smena';

  @override
  String trainingShiftNextDays(int days) {
    return 'Narednih $days dana';
  }

  @override
  String get trainingShiftNextShifts => 'Sledeće smene';

  @override
  String get trainingShiftNoStaff => 'Nema zaposlenih za raspored';

  @override
  String get trainingShiftNoStaffMessage =>
      'Prvo dodaj zaposlene, zaposlene trenere ili trenere u ovu teretanu.';

  @override
  String get trainingShiftNoUpcoming => 'Nema predstojećih smena';

  @override
  String get trainingShiftNoUpcomingMessage =>
      'Kada te menadžer rasporedi, tvoje smene će se pojaviti ovde i dobićeš obaveštenje.';

  @override
  String get trainingShiftNone => 'Nema smena';

  @override
  String get trainingShiftNoneThisWeek => 'Nema smena ove nedelje';

  @override
  String get trainingShiftNoneThisWeekManage =>
      'Isplaniraj ko kada radi. Zaposleni dobijaju obaveštenja o svojim smenama.';

  @override
  String get trainingShiftNoneThisWeekMessage =>
      'Za ovu nedelju još niko nije raspoređen.';

  @override
  String get trainingShiftNoteHint => 'npr. Recepcija, otvaranje';

  @override
  String get trainingShiftNoteOptional => 'Napomena (opciono)';

  @override
  String get trainingShiftOnNow => 'U toku';

  @override
  String get trainingShiftOptions => 'Opcije smene';

  @override
  String get trainingShiftPickStaff => 'Izaberi ko radi u ovoj smeni';

  @override
  String get trainingShiftSeeAll => 'Prikaži sve';

  @override
  String get trainingShiftShifts => 'Smene';

  @override
  String get trainingShiftStaffMember => 'Zaposleni';

  @override
  String trainingShiftStart(String time) {
    return 'Početak $time';
  }

  @override
  String get trainingShiftUpdated => 'Smena je izmenjena';

  @override
  String get trainingSideBoth => 'Obe strane';

  @override
  String get trainingSideLeft => 'Leva';

  @override
  String get trainingSideRight => 'Desna';

  @override
  String get trainingStaffRoleTrainer => 'Trener';

  @override
  String trainingWeekProgram(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Program od $weeks nedelja',
      few: 'Program od $weeks nedelje',
      one: 'Program od $weeks nedelje',
    );
    return '$_temp0';
  }

  @override
  String trainingWorkoutsAssignedByMe(int count) {
    return 'Od mene ($count)';
  }

  @override
  String trainingWorkoutsAssignedFor(String name) {
    return 'Za: $name';
  }

  @override
  String get trainingWorkoutsAssignedForMember => 'Za člana';

  @override
  String trainingWorkoutsAssignedFrom(String name) {
    return 'Od: $name';
  }

  @override
  String get trainingWorkoutsAssignedFromCoach => 'Od tvog trenera';

  @override
  String trainingWorkoutsAssignedToMe(int count) {
    return 'Dodeljeno meni ($count)';
  }

  @override
  String get trainingWorkoutsByMeEmpty =>
      'Još nikome nisi dodelio program.\nOtvori program i dodirni Dodeli.';

  @override
  String get trainingWorkoutsClearSearch => 'Obriši pretragu';

  @override
  String get trainingWorkoutsCreate => 'Napravi';

  @override
  String get trainingWorkoutsMyRoutines => 'Moji programi';

  @override
  String get trainingWorkoutsMyTrainings => 'Moji treninzi';

  @override
  String get trainingWorkoutsNewRoutine => 'Novi program';

  @override
  String get trainingWorkoutsNewTraining => 'Novi trening';

  @override
  String get trainingWorkoutsNoTrainings => 'Nema pronađenih treninga';

  @override
  String get trainingWorkoutsSelfAssigned => 'Samostalno dodeljeno';

  @override
  String trainingWorkoutsSetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serija',
      few: '$count serije',
      one: '$count serija',
    );
    return '$_temp0';
  }

  @override
  String get trainingWorkoutsTabAssigned => 'Dodeljeno';

  @override
  String get trainingWorkoutsTabLibrary => 'Moja biblioteka';

  @override
  String get trainingWorkoutsTabRoutines => 'Programi';

  @override
  String get trainingWorkoutsTabTrainings => 'Treninzi';

  @override
  String get trainingWorkoutsTitle => 'Treninzi';

  @override
  String get trainingWorkoutsToMeEmpty =>
      'Još ti nije dodeljen nijedan program.\nOvde se prikazuju programi koje ti dodeli trener.';

  @override
  String get waterAdd => 'Dodaj';

  @override
  String waterAddCup(String amount) {
    return 'Dodaj $amount';
  }

  @override
  String waterAddFailed(String error) {
    return 'Piće nije upisano: $error';
  }

  @override
  String waterAdded(String amount) {
    return 'Dodato $amount';
  }

  @override
  String waterAddedGoal(String amount) {
    return 'Dodato $amount. Dnevni cilj ispunjen!';
  }

  @override
  String get waterAverage => 'Dnevni prosek';

  @override
  String waterBottleSemantics(String drunk, String goal, int percent) {
    return 'Voda danas: $drunk od $goal, $percent procenata';
  }

  @override
  String waterChartSemantics(int count, int reached) {
    return 'Voda po danu u poslednjih $count dana, od toga $reached sa ispunjenim ciljem';
  }

  @override
  String get waterCustom => 'Drugo';

  @override
  String get waterCustomInvalid => 'Unesi od 1 do 3000 ml';

  @override
  String get waterCustomLabel => 'Količina (ml)';

  @override
  String get waterCustomTitle => 'Dodaj vodu';

  @override
  String get waterDaysReached => 'Cilj ispunjen';

  @override
  String waterDaysReachedValue(int count, int total) {
    return '$count od $total dana';
  }

  @override
  String get waterGoalLine => 'Cilj';

  @override
  String get waterGoalReached => 'Cilj ispunjen!';

  @override
  String get waterHistory => 'Istorija';

  @override
  String waterHistoryDays(int count) {
    return '$count dana';
  }

  @override
  String waterLeft(String amount) {
    return 'Još $amount';
  }

  @override
  String waterLiters(String amount) {
    return '$amount l';
  }

  @override
  String get waterLoadFailed => 'Nismo uspeli da učitamo vodu.';

  @override
  String waterMl(String amount) {
    return '$amount ml';
  }

  @override
  String get waterNoEntries =>
      'Danas još ništa. Dodirni čašu da upišeš prvo piće.';

  @override
  String waterOfGoal(String goal) {
    return 'od $goal';
  }

  @override
  String get waterOpenTracker => 'Otvori praćenje vode';

  @override
  String waterProgress(String drunk, String goal) {
    return '$drunk od $goal';
  }

  @override
  String get waterReminderBody => 'Jedna čaša sada te drži na pravom putu.';

  @override
  String waterReminderBodyLeft(String amount) {
    return 'Još $amount do današnjeg cilja.';
  }

  @override
  String get waterReminderChannel => 'Podsetnici za vodu';

  @override
  String get waterReminderChannelDescription =>
      'Podsetnici da piješ vodu tokom dana';

  @override
  String get waterReminderTitle => 'Vreme je za vodu';

  @override
  String waterRemoved(String amount) {
    return 'Uklonjeno $amount';
  }

  @override
  String waterRingHint(String amount) {
    return 'Dodirni da dodaš $amount, zadrži da otvoriš praćenje vode';
  }

  @override
  String get waterSettingsAddCup => 'Dodaj veličinu';

  @override
  String get waterSettingsCups => 'Veličine čaša';

  @override
  String get waterSettingsCupsHelp =>
      'Do četiri veličine za brzo dodavanje, od 50 do 2000 ml.';

  @override
  String get waterSettingsGoal => 'Dnevni cilj';

  @override
  String waterSettingsGoalAuto(String amount) {
    return 'Automatski · $amount';
  }

  @override
  String get waterSettingsGoalAutoHelp =>
      'Oko 35 ml po kg tvoje poslednje težine (2,5 l bez nje). Dani sa treningom dodaju 500 ml.';

  @override
  String waterSettingsGoalCustom(String amount) {
    return 'Prilagođeno · $amount';
  }

  @override
  String get waterSettingsGoalCustomHelp =>
      'Tvoj cilj. Dani sa treningom i dalje dodaju 500 ml.';

  @override
  String get waterSettingsGoalTitle => 'Dnevni cilj za vodu';

  @override
  String get waterSettingsLess => 'Manje';

  @override
  String get waterSettingsMore => 'Više';

  @override
  String get waterSettingsPermissionDenied =>
      'Dozvoli obaveštenja za Gym Bro da bi dobijao podsetnike za vodu.';

  @override
  String get waterSettingsReminders => 'Podsetnici';

  @override
  String get waterSettingsRemindersHelp =>
      'Na svaka 2 sata od 9:00 do 21:00, dok ne ispuniš dnevni cilj.';

  @override
  String get waterSettingsRemoveCup => 'Ukloni ovu veličinu';

  @override
  String get waterSettingsUseAuto => 'Automatski';

  @override
  String get waterSettingsUseCustom => 'Prilagođeno';

  @override
  String get waterStreak => 'Zaredom';

  @override
  String waterStreakValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String get waterTitle => 'Voda';

  @override
  String get waterTodayEntries => 'Današnja pića';

  @override
  String get waterUndo => 'Poništi';

  @override
  String waterWorkoutBonus(String amount) {
    return '+$amount zbog današnjeg treninga';
  }

  @override
  String get workoutCompleteDone => 'Gotovo';

  @override
  String get workoutCompleteDuration => 'Trajanje';

  @override
  String workoutCompleteForClient(String name) {
    return 'Upisano za: $name';
  }

  @override
  String get workoutCompleteFreezes => 'Zamrzavanja niza';

  @override
  String workoutCompleteMilestone(int count) {
    return '$count treninga zaredom!';
  }

  @override
  String workoutCompleteMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get workoutCompleteNotCounted =>
      'Ovaj trening se ne računa u niz. Treninzi se računaju kad su se već desili i upisani su do kraja sledećeg dana.';

  @override
  String get workoutCompletePrs => 'Rekordi';

  @override
  String workoutCompleteRankClimb(int rank, String gym) {
    return '#$rank u: $gym';
  }

  @override
  String workoutCompleteRankUp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gore $count mesta na tabeli nizova',
      few: 'Gore $count mesta na tabeli nizova',
      one: 'Gore 1 mesto na tabeli nizova',
    );
    return '$_temp0';
  }

  @override
  String get workoutCompleteSets => 'Serije';

  @override
  String get workoutCompleteShare => 'Podeli trening';

  @override
  String get workoutCompleteStreakLabel => 'treninga zaredom';

  @override
  String get workoutCompleteSubtitle => 'Odlično. Svako ponavljanje se računa.';

  @override
  String workoutCompleteTierUnlocked(String tier) {
    return '$tier otključan!';
  }

  @override
  String workoutCompleteTierUnlockedBody(int count) {
    return '$count treninga zaredom. Nova značka se vidi na tvom avataru.';
  }

  @override
  String get workoutCompleteTitle => 'Trening završen!';

  @override
  String workoutCompleteToNextTier(int count, String tier) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count treninga do: $tier',
      few: 'Još $count treninga do: $tier',
      one: 'Još 1 trening do: $tier',
    );
    return '$_temp0';
  }

  @override
  String get workoutCompleteViewStreak => 'Pogledaj niz';

  @override
  String get workoutCompleteVolume => 'Obim';

  @override
  String get workoutCompleteWeekOnTrack => 'Na dobrom putu';

  @override
  String workoutCompleteWeekPlanned(int done, int total) {
    return 'Ove nedelje: $done od $total planiranih treninga';
  }

  @override
  String workoutCompleteWeekTarget(int done, int required) {
    return 'Ove nedelje: $done od $required treninga';
  }

  @override
  String get workoutLogAddExercise => 'Dodaj vežbu';

  @override
  String get workoutLogAddToTrainings => 'Dodaj u treninge';

  @override
  String get workoutLogAddToTrainingsMessage =>
      'Sačuvaj ove vežbe, serije i težine kao trening da bi ga sledeći put upisao/la ili započeo/la jednim dodirom.';

  @override
  String get workoutLogAddToTrainingsTitle => 'Dodati u tvoje treninge?';

  @override
  String get workoutLogCalendarDone => 'Trening';

  @override
  String workoutLogCalendarSemantics(String title) {
    return 'Trening: $title';
  }

  @override
  String get workoutLogChooseTraining => 'Izaberi trening (nije obavezno)';

  @override
  String get workoutLogClearTraining => 'Bez treninga';

  @override
  String get workoutLogDate => 'Datum';

  @override
  String get workoutLogDuration => 'Trajanje';

  @override
  String get workoutLogExercises => 'Vežbe';

  @override
  String get workoutLogFutureError =>
      'Vreme početka ne može biti u budućnosti.';

  @override
  String get workoutLogFutureSlot => 'Trening možeš da upišeš kad počne.';

  @override
  String workoutLogMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get workoutLogMissingRepsError =>
      'Unesi broj ponavljanja za svaku seriju ili je prebaci na otkaz.';

  @override
  String get workoutLogNoExercisesError => 'Dodaj bar jednu vežbu.';

  @override
  String get workoutLogNoExercisesHint =>
      'Dodaj vežbe koje si radio/la ili izaberi trening iznad.';

  @override
  String get workoutLogNotNow => 'Ne sada';

  @override
  String get workoutLogPickTraining => 'Šta si trenirao/la?';

  @override
  String get workoutLogRemoveSet => 'Ukloni ovu seriju';

  @override
  String get workoutLogRepeatSet => 'Ponovi ovu seriju';

  @override
  String get workoutLogReplace => 'Zameni';

  @override
  String workoutLogReplaceMessage(String name) {
    return 'Vežbe koje si uneo/la biće zamenjene vežbama iz treninga $name.';
  }

  @override
  String get workoutLogReplaceTitle => 'Zameniti vežbe?';

  @override
  String get workoutLogReps => 'Ponavljanja';

  @override
  String get workoutLogSaved => 'Trening je upisan';

  @override
  String get workoutLogScheduleEmptyDay =>
      'Ništa za ovaj dan. Dodirni sat da upišeš trening.';

  @override
  String workoutLogSetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serija',
      few: '$count serije',
      one: '$count serija',
    );
    return '$_temp0';
  }

  @override
  String workoutLogSetNumber(int number) {
    return 'Serija $number';
  }

  @override
  String workoutLogSlotLabel(String time) {
    return '$time, upiši trening';
  }

  @override
  String get workoutLogStart => 'Početak';

  @override
  String get workoutLogTitle => 'Upiši trening';

  @override
  String get workoutLogTraining => 'Trening';

  @override
  String get workoutLogTrainingHelper =>
      'Izaberi trening da popuniš njegove vežbe ili ih dodaj ispod.';

  @override
  String get workoutPickerAssigned => 'Od tvog trenera';

  @override
  String workoutPickerLastLogged(String date) {
    return 'Poslednji put $date';
  }

  @override
  String get workoutPickerLibrary => 'Svi treninzi';

  @override
  String get workoutPickerNoResults => 'Nema pronađenih treninga';

  @override
  String get workoutPickerRecent => 'Već odrađeni';

  @override
  String get workoutPickerSearchHint => 'Pretraži treninge';

  @override
  String workoutTrainingCopyName(String name) {
    return '$name (kopija)';
  }

  @override
  String workoutTrainingCopySaved(String name) {
    return '„$name” je sačuvan u tvojim treninzima';
  }

  @override
  String get workoutTrainingInNoRoutine => 'Nije ni u jednoj tvojoj rutini';

  @override
  String get workoutTrainingLockedMessage =>
      'Ovaj trening već ima upisane sesije koje prikazuju njegove vežbe, pa se serije ne mogu menjati. I dalje možeš da menjaš naziv, fotografiju, beleške, vidljivost i rutine.';

  @override
  String get workoutTrainingNoRoutines => 'Još nisi napravio/la nijednu rutinu';

  @override
  String get workoutTrainingRoutines => 'Rutine';

  @override
  String get workoutTrainingRoutinesDone => 'Gotovo';

  @override
  String get workoutTrainingRoutinesHint =>
      'Tvoje rutine koje sadrže ovaj trening. U nove se dodaje na kraj; nedelju i dan podesi u rutini.';

  @override
  String get workoutTrainingRoutinesLoading => 'Učitavanje tvojih rutina…';

  @override
  String get workoutTrainingRoutinesUnavailable => 'Rutine nije moguće učitati';

  @override
  String get workoutTrainingSaveAsCopy => 'Sačuvaj kao novi trening';

  @override
  String wrappedActiveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'u $count različitih dana',
      one: 'u 1 danu',
    );
    return '$_temp0';
  }

  @override
  String get wrappedBadges => 'Osvojeni bedževi';

  @override
  String get wrappedBannerBody => 'Treninzi, dizanja, nizovi i još mnogo toga.';

  @override
  String get wrappedBannerCta => 'Pogledaj';

  @override
  String get wrappedBannerKicker => 'Gym Bro Wrapped';

  @override
  String wrappedBannerTitle(String year) {
    return 'Tvoja $year. u treningu je spremna';
  }

  @override
  String get wrappedBestLifts => 'Tvoja najjača dizanja (procenjeni 1RM)';

  @override
  String wrappedBestMonth(String month, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '$count trening',
    );
    return 'Najjači mesec: $month, $_temp0';
  }

  @override
  String wrappedBusiestDay(String day) {
    return 'Tvoj dan: $day';
  }

  @override
  String wrappedChallenges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count završenih izazova',
      few: '$count završena izazova',
      one: '$count završen izazov',
    );
    return '$_temp0';
  }

  @override
  String wrappedCheckIns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dolazaka',
      few: 'dolaska',
      one: 'dolazak',
    );
    return '$_temp0';
  }

  @override
  String wrappedClasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odrađenih časova',
      few: '$count odrađena časa',
      one: '$count odrađen čas',
    );
    return '$_temp0';
  }

  @override
  String get wrappedClose => 'Zatvori';

  @override
  String get wrappedDone => 'Gotovo';

  @override
  String wrappedEmptyBody(String year) {
    return 'U $year. ništa nije upisano. Tvoj sledeći Wrapped počinje sledećim treningom.';
  }

  @override
  String get wrappedEmptyTitle => 'Mirna godina';

  @override
  String get wrappedFavouriteGym => 'Tvoja druga kuća';

  @override
  String wrappedFavouriteHour(String time) {
    return 'Omiljeno vreme za trening: $time';
  }

  @override
  String wrappedFirstWorkout(String date) {
    return 'Sve je počelo $date.';
  }

  @override
  String get wrappedGymKicker => 'U teretani';

  @override
  String wrappedHours(String hours) {
    return '$hours sati treninga';
  }

  @override
  String wrappedInARow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'treninga zaredom',
      few: 'treninga zaredom',
      one: 'trening zaredom',
    );
    return '$_temp0';
  }

  @override
  String get wrappedIntroHint => 'Dodirni za početak';

  @override
  String get wrappedIntroKicker => 'Tvoja godina treninga';

  @override
  String get wrappedIntroWord => 'Wrapped';

  @override
  String wrappedLiftDetail(String weight, int reps) {
    return '$weight × $reps';
  }

  @override
  String get wrappedLoadFailed => 'Nije moguće učitati tvoj Wrapped.';

  @override
  String get wrappedLongestStreak => 'Najduži niz';

  @override
  String get wrappedNext => 'Sledeće';

  @override
  String wrappedNoData(String year) {
    return 'U $year. nije upisan nijedan trening.';
  }

  @override
  String wrappedNotYet(String year, String date) {
    return 'Tvoj Wrapped za $year. otvara se $date.';
  }

  @override
  String wrappedPrCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'novih rekorda',
      few: 'nova rekorda',
      one: 'novi rekord',
      zero: 'Nema novih rekorda',
    );
    return '$_temp0';
  }

  @override
  String get wrappedPrKicker => 'Lični rekordi';

  @override
  String get wrappedPrevious => 'Prethodno';

  @override
  String get wrappedRetry => 'Pokušaj ponovo';

  @override
  String get wrappedRhythmKicker => 'Tvoj ritam';

  @override
  String wrappedSetsReps(String sets, String reps) {
    return '$sets serija · $reps ponavljanja';
  }

  @override
  String get wrappedShare => 'Podeli u priču';

  @override
  String get wrappedShareFailed => 'Nije moguće napraviti sliku.';

  @override
  String wrappedSlideLabel(int index, int count) {
    return 'Slajd $index od $count';
  }

  @override
  String get wrappedStreakKicker => 'Doslednost';

  @override
  String get wrappedSummaryDays => 'Aktivni dani';

  @override
  String get wrappedSummaryHours => 'Sati';

  @override
  String get wrappedSummaryKicker => 'To je to';

  @override
  String get wrappedSummaryPrs => 'Rekordi';

  @override
  String get wrappedSummaryStreak => 'Najbolji niz';

  @override
  String get wrappedSummaryTop => 'Omiljena vežba';

  @override
  String get wrappedSummaryVolume => 'Podignuto';

  @override
  String get wrappedSummaryWorkouts => 'Treninzi';

  @override
  String get wrappedTitle => 'Gym Bro Wrapped';

  @override
  String get wrappedTopKicker => 'Vežbe koje si najviše radio';

  @override
  String wrappedTopSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serija',
      few: '$count serije',
      one: '$count serija',
    );
    return '$_temp0';
  }

  @override
  String wrappedVolumeCars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To je otprilike $count automobila 🚗',
      few: 'To su otprilike $count automobila 🚗',
      one: 'To je otprilike $count automobil 🚗',
    );
    return '$_temp0';
  }

  @override
  String wrappedVolumeElephants(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To je otprilike $count slonova 🐘',
      few: 'To su otprilike $count slona 🐘',
      one: 'To je otprilike $count slon 🐘',
    );
    return '$_temp0';
  }

  @override
  String get wrappedVolumeKicker => 'Ukupno si podigao';

  @override
  String wrappedVolumePianos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To je otprilike $count klavira 🎹',
      few: 'To su otprilike $count klavira 🎹',
      one: 'To je otprilike $count klavir 🎹',
    );
    return '$_temp0';
  }

  @override
  String get wrappedWorkoutsKicker => 'Ove godine si odradio';

  @override
  String wrappedWorkoutsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'treninga',
      few: 'treninga',
      one: 'trening',
    );
    return '$_temp0';
  }
}

/// The translations for Serbian, using the Latin script (`sr_Latn`).
class AppLocalizationsSrLatn extends AppLocalizationsSr {
  AppLocalizationsSrLatn() : super('sr_Latn');

  @override
  String get accessOpenHint => 'Otvori';

  @override
  String get accessPrivate => 'Privatno · više nemaš pristup';

  @override
  String get accessUnavailable => 'Više nije dostupno · obrisano je';

  @override
  String get adminDbAddRow => 'Dodaj red';

  @override
  String adminDbDeleteAction(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obriši $count redova',
      few: 'Obriši $count reda',
      one: 'Obriši 1 red',
    );
    return '$_temp0';
  }

  @override
  String adminDbDeleteMessage(String table) {
    return 'Ovo se ne može poništiti. Upišite naziv tabele ($table) za potvrdu.';
  }

  @override
  String get adminDbDeleteRow => 'Obriši red';

  @override
  String adminDbDeleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obrisati $count redova?',
      few: 'Obrisati $count reda?',
      one: 'Obrisati ovaj red?',
    );
    return '$_temp0';
  }

  @override
  String get adminDbDeleteUserNote => 'Briše se i njihov nalog za prijavu.';

  @override
  String adminDbDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obrisano $count redova',
      few: 'Obrisana $count reda',
      one: 'Obrisan 1 red',
    );
    return '$_temp0';
  }

  @override
  String adminDbFilterTables(int count) {
    return 'Filtriraj $count tabela';
  }

  @override
  String get adminDbForce => 'Obriši i ono što smeta';

  @override
  String adminDbForceHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count redova',
      few: '$count reda',
      one: '1 red',
    );
    return 'Prvo briše te redove i sve ispod njih: ukupno $_temp0 pored ovog.';
  }

  @override
  String get adminDbHasDefault => 'prazno = podrazumevano';

  @override
  String get adminDbImpactBlocking =>
      'Smeta (brisanje se odbija dok ovo postoji)';

  @override
  String adminDbImpactDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count redova',
      few: '$count reda',
      one: '1 red',
    );
    return 'Briše se zajedno ($_temp0)';
  }

  @override
  String get adminDbImpactIntro =>
      'Brisanje ovog reda utiče i na druge podatke:';

  @override
  String get adminDbImpactNothing => 'Ništa drugo ne upućuje na ovaj red.';

  @override
  String get adminDbImpactNulled => 'Ostaje, veza se prazni';

  @override
  String get adminDbImpactTitle => 'Pre brisanja';

  @override
  String get adminDbInsert => 'Dodaj';

  @override
  String get adminDbInserted => 'Red je dodat';

  @override
  String get adminDbInvalidJson => 'Nije ispravan JSON';

  @override
  String get adminDbLoadMore => 'Učitaj još';

  @override
  String get adminDbNeedsJsonArray =>
      'Potreban je JSON niz, npr. [\"a\", \"b\"]';

  @override
  String adminDbNewRow(String table) {
    return 'Novi red: $table';
  }

  @override
  String get adminDbOnDeleteCascade => 'brišu se zajedno';

  @override
  String get adminDbOnDeleteRestrict => 'sprečavaju brisanje';

  @override
  String get adminDbOnDeleteSetNull => 'prazne se pri brisanju';

  @override
  String adminDbOpenReferenced(String table) {
    return 'Otvori u $table';
  }

  @override
  String adminDbRefSummary(int count, String action) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count redova',
      few: '$count reda',
      one: '1 red',
    );
    return '$_temp0 · $action';
  }

  @override
  String get adminDbReferencedBy => 'Povezano iz';

  @override
  String get adminDbReviewSubtitle =>
      'Potvrdite da su nove teretane i prodavnice stvarne';

  @override
  String get adminDbSave => 'Sačuvaj';

  @override
  String get adminDbSaved => 'Sačuvano';

  @override
  String get adminDbSearchRows => 'Pretraži tekstualne kolone ili nalepi id';

  @override
  String get adminDbSetNull => 'Postavi na NULL';

  @override
  String get adminDbSetValue => 'Unesi vrednost';

  @override
  String adminDbShowing(int shown, int total) {
    return 'Prikazano $shown od $total';
  }

  @override
  String adminDbTableSummary(int rows, int columns) {
    String _temp0 = intl.Intl.pluralLogic(
      rows,
      locale: localeName,
      other: '$rows redova',
      few: '$rows reda',
      one: '1 red',
    );
    return '$_temp0 · $columns kolona';
  }

  @override
  String get adminDbTitle => 'Baza podataka';

  @override
  String get adminDbWarning =>
      'Direktno menjate žive podatke. Izmene zaobilaze provere aplikacije i ne mogu se poništiti; svaka izmena se beleži.';

  @override
  String get appTitle => 'Gym Bro';

  @override
  String archiveDayLabel(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
      zero: 'ništa',
    );
    return '$day, $_temp0';
  }

  @override
  String get archiveLoadFailed => 'Nije moguće učitati arhivu';

  @override
  String get archiveNextMonth => 'Sledeći mesec';

  @override
  String archiveNoPosts(String month) {
    return 'Nema arhiviranih objava iz perioda: $month';
  }

  @override
  String archiveNoStories(String month) {
    return 'Nema priča u periodu: $month';
  }

  @override
  String archiveNothingOnDay(String day) {
    return 'Ništa za $day';
  }

  @override
  String get archiveOnlyYou => 'Samo ti vidiš svoju arhivu.';

  @override
  String get archivePostAction => 'Arhiviraj';

  @override
  String get archivePostArchived =>
      'Objava je arhivirana. Sada je vidiš samo ti.';

  @override
  String get archivePostBanner => 'Arhivirano — samo ti vidiš ovu objavu';

  @override
  String get archivePostRestored => 'Objava je ponovo na tvom profilu';

  @override
  String get archivePostUnarchive => 'Prikaži na profilu';

  @override
  String get archivePostsHint =>
      'Arhivirane objave su skrivene sa profila i iz feeda dok ih ponovo ne prikažeš.';

  @override
  String get archivePrevMonth => 'Prethodni mesec';

  @override
  String get archiveStoriesHint => 'Priče ostaju ovde i posle svoja 24 sata.';

  @override
  String get archiveStoryLive => 'Aktivna';

  @override
  String get archiveStoryShared => 'Podeljeno u priči';

  @override
  String get archiveStoryText => 'Tekstualna priča';

  @override
  String get archiveSubtitle => 'Tvoje priče i arhivirane objave';

  @override
  String get archiveTabPosts => 'Objave';

  @override
  String get archiveTabStories => 'Priče';

  @override
  String get archiveTitle => 'Arhiva';

  @override
  String get archiveViewCalendar => 'Kalendar';

  @override
  String get archiveViewList => 'Lista';

  @override
  String archiveWholeMonth(String month) {
    return 'Ceo mesec: $month';
  }

  @override
  String bodyChangeInRange(String range) {
    return 'za $range';
  }

  @override
  String bodyChangeSince(String date) {
    return 'od $date';
  }

  @override
  String get bodyCompareAfter => 'Posle';

  @override
  String get bodyCompareBefore => 'Pre';

  @override
  String bodyCompareDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      few: '$count dana',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String bodyCompareDiff(String change, String span) {
    return '$change za $span';
  }

  @override
  String bodyComparePick(String which) {
    return '$which: izaberi fotografiju';
  }

  @override
  String get bodyCompareSliderLabel => 'Razdelnik pre i posle';

  @override
  String get bodyCompareSwap => 'Zameni pre i posle';

  @override
  String get bodyCompareTitle => 'Uporedi';

  @override
  String bodyCompareWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nedelja',
      few: '$count nedelje',
      one: '$count nedelju',
    );
    return '$_temp0';
  }

  @override
  String get bodyGoalEditTitle => 'Izmeni ciljnu težinu';

  @override
  String bodyGoalEtaFlat(String goal) {
    return 'Tvoj trend miruje, pa još nema datuma za $goal.';
  }

  @override
  String bodyGoalEtaNoData(String goal) {
    return 'Izmeri se nekoliko puta tokom nedelju-dve da vidiš kada ćeš stići do $goal.';
  }

  @override
  String bodyGoalEtaOnTrack(String rate, String goal, String date) {
    return 'Sa $rate nedeljno stići ćeš do $goal oko $date.';
  }

  @override
  String bodyGoalEtaReached(String goal) {
    return 'Stigao si do cilja od $goal. Svaka čast!';
  }

  @override
  String bodyGoalEtaTooFar(String rate, String goal) {
    return 'Sa $rate nedeljno, $goal je dalje od tri godine.';
  }

  @override
  String bodyGoalEtaWrongWay(String rate, String goal) {
    return 'Sa $rate nedeljno udaljavaš se od cilja $goal. Male, stalne promene se sabiraju.';
  }

  @override
  String get bodyGoalFieldLabel => 'Ciljna težina';

  @override
  String bodyGoalInvalid(String min, String max) {
    return 'Unesi cilj između $min i $max';
  }

  @override
  String bodyGoalLineLabel(String value) {
    return 'Cilj $value';
  }

  @override
  String get bodyGoalRemove => 'Ukloni cilj';

  @override
  String get bodyGoalSetHint =>
      'Vidi liniju cilja na grafikonu i kada ćeš stići do nje';

  @override
  String get bodyGoalSetTitle => 'Postavi ciljnu težinu';

  @override
  String get bodyGoalSheetHelp =>
      'Nacrtaćemo je na grafikonu i proceniti kada ćeš stići do nje.';

  @override
  String bodyGoalSheetHelpCurrent(String current) {
    return 'Tvoj trend težine je $current. Nacrtaćemo cilj na grafikonu i proceniti kada ćeš stići do njega.';
  }

  @override
  String bodyGoalToGo(String value) {
    return 'još $value';
  }

  @override
  String bodyLastWeighIn(String value, String date) {
    return 'Poslednje merenje $value · $date';
  }

  @override
  String get bodyLegendGoal => 'Cilj';

  @override
  String get bodyLegendTrend => 'Trend';

  @override
  String get bodyLegendWeighIns => 'Merenja';

  @override
  String get bodyMetricArm => 'Ruka';

  @override
  String get bodyMetricBodyFat => 'Masnoća';

  @override
  String get bodyMetricChest => 'Grudi';

  @override
  String get bodyMetricHips => 'Kukovi';

  @override
  String get bodyMetricNeck => 'Vrat';

  @override
  String get bodyMetricThigh => 'Butina';

  @override
  String get bodyMetricWaist => 'Struk';

  @override
  String get bodyNeedAnyValue => 'Unesi težinu, masnoću ili bar jednu meru';

  @override
  String get bodyPhotoAdd => 'Dodaj fotografiju';

  @override
  String get bodyPhotoAddTitle => 'Nova fotografija napretka';

  @override
  String get bodyPhotoDeleteMessage => 'Fotografija će biti trajno uklonjena.';

  @override
  String get bodyPhotoDeleteTitle => 'Obrisati fotografiju?';

  @override
  String get bodyPhotoDeleteTooltip => 'Obriši fotografiju';

  @override
  String get bodyPhotoFromGallery => 'Izaberi iz galerije';

  @override
  String get bodyPhotoTake => 'Slikaj';

  @override
  String get bodyPhotoTooLarge => 'Ta fotografija je veća od 20 MB.';

  @override
  String get bodyPhotoWeightHelp =>
      'Ostavi prazno da se uzme najbliže merenje.';

  @override
  String get bodyPhotoWeightOptional => 'Težina (opciono)';

  @override
  String bodyPhotosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotografija',
      few: '$count fotografije',
      one: '$count fotografija',
    );
    return '$_temp0';
  }

  @override
  String get bodyPhotosEmptyMessage =>
      'Slikaj se spreda, sa strane i otpozadi na svakih nekoliko nedelja, pa uporedi bilo koje dve.';

  @override
  String get bodyPhotosEmptyTitle => 'Vidi koliko si napredovao';

  @override
  String get bodyPhotosPrivate => 'Samo ti ih vidiš.';

  @override
  String get bodyPhotosPrivateDetail =>
      'Fotografije napretka se nikad ne pojavljuju u objavama, a treneri ih ne vide.';

  @override
  String get bodyPhotosTab => 'Fotografije';

  @override
  String get bodyPoseAll => 'Sve';

  @override
  String get bodyPoseBack => 'Otpozadi';

  @override
  String get bodyPoseFront => 'Spreda';

  @override
  String get bodyPoseOther => 'Ostalo';

  @override
  String get bodyPoseSide => 'Sa strane';

  @override
  String get bodyRange1y => '1G';

  @override
  String bodyRatePerWeek(String rate) {
    return '$rate nedeljno';
  }

  @override
  String bodyTapeOutOfRange(
    String metric,
    String min,
    String max,
    String unit,
  ) {
    return '$metric mora biti između $min i $max $unit';
  }

  @override
  String get bodyTapeSection => 'Mere tela';

  @override
  String bodyTapeSectionHint(String unit) {
    return 'Opciono, u $unit';
  }

  @override
  String bodyTooltipTrend(String value) {
    return 'Trend $value';
  }

  @override
  String bodyTooltipWeighIn(String value) {
    return 'Merenje $value';
  }

  @override
  String get bodyTrendSeries => 'Trend težine';

  @override
  String get bodyTrendWeight => 'Trend težine';

  @override
  String get businessCheckInAllTime => 'Ukupno';

  @override
  String get businessCheckInAttendanceTitle => 'Dolasci';

  @override
  String get businessCheckInBusiestHours => 'Najposećeniji termini';

  @override
  String get businessCheckInByStaff => 'prijavilo osoblje';

  @override
  String get businessCheckInCameraDenied => 'Pristup kameri je isključen';

  @override
  String get businessCheckInCameraDeniedMessage =>
      'Dozvoli pristup kameri za Gym Bro u podešavanjima uređaja da bi skenirao kodove članova. Članove i dalje možeš da prijaviš po imenu.';

  @override
  String businessCheckInCameraStartFailed(String code) {
    return 'Kamera nije mogla da se pokrene ($code).';
  }

  @override
  String get businessCheckInCameraUnavailable => 'Kamera nije dostupna';

  @override
  String get businessCheckInCameraUnsupportedMessage =>
      'Ovaj uređaj ne može da skenira kodove. Prijavi članove po imenu.';

  @override
  String get businessCheckInCheckInAction => 'Prijavi';

  @override
  String get businessCheckInCheckIns => 'Prijave';

  @override
  String businessCheckInCheckedInAt(String time) {
    return 'Prijavljen u $time';
  }

  @override
  String get businessCheckInCheckingIn => 'Prijavljivanje…';

  @override
  String get businessCheckInClearSearch => 'Obriši pretragu';

  @override
  String businessCheckInCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijava',
      few: '$count prijave',
      one: '$count prijava',
    );
    return '$_temp0';
  }

  @override
  String businessCheckInDailyChartSemantics(
    int days,
    int total,
    String average,
  ) {
    return 'Grafikon prijava po danima, poslednjih $days dana: ukupno $total, prosečno $average dnevno.';
  }

  @override
  String get businessCheckInDismissHint => 'zatvori';

  @override
  String get businessCheckInGymFallback => 'Teretana';

  @override
  String businessCheckInHourlyChartSemantics(String hours) {
    return 'Grafikon prijava po satima. Najveća gužva: $hours.';
  }

  @override
  String businessCheckInLastDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Poslednjih $days dana',
      few: 'Poslednja $days dana',
      one: 'Poslednji $days dan',
    );
    return '$_temp0';
  }

  @override
  String businessCheckInLastVisit(String when) {
    return 'Poslednji dolazak: $when';
  }

  @override
  String get businessCheckInManual => 'Ručna prijava';

  @override
  String get businessCheckInManualShort => 'Ručno';

  @override
  String get businessCheckInMemberFallback => 'Član';

  @override
  String businessCheckInMembersInDays(int days) {
    return 'Članovi ($days d)';
  }

  @override
  String businessCheckInMembershipEnded(String type, String date) {
    return '$type · istekla $date';
  }

  @override
  String businessCheckInMembershipValidUntil(String type, String date) {
    return '$type · važi do $date';
  }

  @override
  String businessCheckInNewCodeIn(String time) {
    return 'Novi kod za $time';
  }

  @override
  String get businessCheckInNextDay => 'Sledeći dan';

  @override
  String get businessCheckInNoCheckInsInPeriod =>
      'Još nema prijava u ovom periodu.';

  @override
  String get businessCheckInNoGymMessage =>
      'Kada te teretana doda kao člana, ovde će se pojaviti tvoj kod za prijavu.';

  @override
  String get businessCheckInNoGymTitle => 'Nema teretane za prijavu';

  @override
  String get businessCheckInNoMatches => 'Nema članova koji odgovaraju';

  @override
  String get businessCheckInNoMatchesMessage => 'Probaj drugo ime ili e-mail.';

  @override
  String get businessCheckInNoMembers => 'Još nema članova';

  @override
  String get businessCheckInNoMembersMessage =>
      'Ovde se prikazuju članovi dodati u ovu teretanu.';

  @override
  String get businessCheckInNoMembershipOnFile => 'Nema evidentirane članarine';

  @override
  String get businessCheckInNoVisitsInPeriod => 'Nema dolazaka u ovom periodu.';

  @override
  String get businessCheckInNoVisitsMessage =>
      'Ovde će biti prikazane tvoje prijave.';

  @override
  String get businessCheckInNoVisitsTitle => 'Još nema dolazaka';

  @override
  String get businessCheckInNoneOnDay => 'Nema prijava tog dana';

  @override
  String get businessCheckInNoneToday => 'Danas još nema prijava';

  @override
  String get businessCheckInNotEnoughData => 'Još nema dovoljno podataka.';

  @override
  String get businessCheckInOpenScanner => 'Otvori skener';

  @override
  String businessCheckInPeak(String hours) {
    return 'Najveća gužva: $hours';
  }

  @override
  String get businessCheckInPickDayHelp => 'Prikaži prijave za';

  @override
  String get businessCheckInPointCamera => 'Usmeri kameru ka kodu člana';

  @override
  String get businessCheckInPreviousDay => 'Prethodni dan';

  @override
  String get businessCheckInQrNotConfigured =>
      'QR prijava još nije podešena na ovom serveru. Zamoli recepciju da te prijavi po imenu.';

  @override
  String get businessCheckInQrScan => 'QR skeniranje';

  @override
  String businessCheckInQrSemantics(String gym) {
    return 'QR kod za prijavu u teretanu $gym';
  }

  @override
  String get businessCheckInRecentVisits => 'Nedavni dolasci';

  @override
  String get businessCheckInRefreshCode => 'Osveži kod';

  @override
  String businessCheckInRefreshFailed(String error) {
    return 'Osvežavanje nije uspelo: $error';
  }

  @override
  String get businessCheckInRefreshingCode => 'Osvežavanje koda…';

  @override
  String get businessCheckInResultCheckedIn => 'Prijavljen';

  @override
  String get businessCheckInResultDuplicate => 'Već prijavljen';

  @override
  String get businessCheckInResultFailed => 'Prijava nije uspela';

  @override
  String get businessCheckInResultNoMembership => 'Nema aktivnu članarinu';

  @override
  String get businessCheckInScanHint => 'Skeniraj kod člana da ga prijaviš.';

  @override
  String get businessCheckInScanTitle => 'Skeniranje prijave';

  @override
  String get businessCheckInScanTooltip => 'Skeniraj prijave';

  @override
  String get businessCheckInSearchHint =>
      'Pretraži članove po imenu ili e-mailu';

  @override
  String businessCheckInSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijavljenih u ovoj sesiji',
      few: '$count prijavljena u ovoj sesiji',
      one: '$count prijavljen u ovoj sesiji',
    );
    return '$_temp0';
  }

  @override
  String get businessCheckInShowAtDesk => 'Pokaži ovaj kod na recepciji';

  @override
  String get businessCheckInShowMore => 'Prikaži još';

  @override
  String get businessCheckInStaffNotice =>
      'Ovde si osoblje, ne član. Ovaj kod služi za testiranje skenera.';

  @override
  String get businessCheckInThisWeek => 'Ove nedelje';

  @override
  String get businessCheckInTitle => 'Prijava u teretanu';

  @override
  String get businessCheckInTopMembers => 'Najredovniji članovi';

  @override
  String get businessCheckInTorchOff => 'Isključi blic';

  @override
  String get businessCheckInTorchOn => 'Uključi blic';

  @override
  String businessCheckInTotalPerDay(int count, String average) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijava',
      few: '$count prijave',
      one: '$count prijava',
    );
    return '$_temp0 · $average dnevno';
  }

  @override
  String get businessCheckInVisitsThisMonth => 'Dolasci ovog meseca';

  @override
  String businessCheckInVisitsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dolazaka',
      few: 'dolaska',
      one: 'dolazak',
    );
    return '$_temp0';
  }

  @override
  String get businessCheckInYesterday => 'Juče';

  @override
  String get businessGymAddExistingUser => 'Dodaj postojećeg korisnika';

  @override
  String get businessGymAddExistingUserHint =>
      'Pretraži korisnike koji su već u sistemu';

  @override
  String get businessGymAddMember => 'Dodaj člana';

  @override
  String get businessGymAlreadyMember => 'Već je član';

  @override
  String get businessGymAssign => 'Dodeli';

  @override
  String get businessGymAssignMembership => 'Dodeli članarinu';

  @override
  String get businessGymCancelMembership => 'Otkaži članarinu';

  @override
  String businessGymCancelMembershipMessage(String member, String type) {
    return 'Članarina „$type“ korisnika $member biće označena kao neaktivna. Istorija naplate se čuva.';
  }

  @override
  String get businessGymCancelMembershipTitle => 'Otkazati članarinu?';

  @override
  String businessGymDeleteMembershipMessage(String type) {
    return 'Ovim se trajno brišu članarina „$type“ i njene fakture. Da bi istorija ostala sačuvana, koristi Otkaži.';
  }

  @override
  String get businessGymDeleteMembershipTitle => 'Obrisati članarinu?';

  @override
  String get businessGymDetailAttendance => 'Dolasci';

  @override
  String get businessGymDetailInvoices => 'Fakture';

  @override
  String get businessGymDetailManage => 'Upravljaj';

  @override
  String get businessGymDetailManageMembers => 'Upravljaj članovima';

  @override
  String get businessGymDetailManageMembershipTypes =>
      'Upravljaj vrstama članarina';

  @override
  String get businessGymDetailMembers => 'Članovi';

  @override
  String businessGymDetailMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova',
      few: '$count člana',
      one: '$count član',
    );
    return '$_temp0';
  }

  @override
  String get businessGymDetailMembershipTypes => 'Vrste članarina';

  @override
  String get businessGymDetailMembershipTypesHint =>
      'Podesi cenovne planove na koje se članovi mogu upisati.';

  @override
  String businessGymDetailMore(int count) {
    return '+ još $count';
  }

  @override
  String get businessGymDetailPosts => 'Objave';

  @override
  String get businessGymDetailScanCheckIns => 'Skeniraj prijave';

  @override
  String get businessGymDetailSchedule => 'Raspored';

  @override
  String get businessGymDuration => 'Trajanje';

  @override
  String get businessGymEditMember => 'Izmeni člana';

  @override
  String get businessGymEmail => 'Imejl';

  @override
  String get businessGymExtend => 'Produži';

  @override
  String get businessGymExtendMembership => 'Produži članarinu';

  @override
  String businessGymExtendedUntil(String date) {
    return 'Produženo do $date';
  }

  @override
  String get businessGymFirstName => 'Ime';

  @override
  String get businessGymFormAddLogo => 'Dodaj logo';

  @override
  String get businessGymFormDelete => 'Obriši biznis';

  @override
  String businessGymFormDeleteTitle(String name) {
    return 'Obrisati $name?';
  }

  @override
  String businessGymFormDeleted(String name) {
    return 'Obrisano: $name';
  }

  @override
  String get businessGymFormFrom => 'Od';

  @override
  String get businessGymFormLocation => 'Lokacija';

  @override
  String get businessGymFormName => 'Naziv';

  @override
  String get businessGymFormSaveChanges => 'Sačuvaj izmene';

  @override
  String get businessGymFormSelectWorkingDay => 'Izaberi bar jedan radni dan';

  @override
  String get businessGymFormTitleEdit => 'Izmeni biznis';

  @override
  String get businessGymFormTo => 'Do';

  @override
  String get businessGymFormWorkingDays => 'Radni dani';

  @override
  String get businessGymFormWorkingHours => 'Radno vreme';

  @override
  String get businessGymGym => 'Teretana';

  @override
  String get businessGymInviteMemberTitle => 'Pozovi člana';

  @override
  String get businessGymInviteNewMember => 'Pozovi novog člana';

  @override
  String get businessGymInviteNewMemberHint => 'Pošalji link za poziv imejlom';

  @override
  String get businessGymInviteResent => 'Pozivnica je ponovo poslata';

  @override
  String get businessGymInviteResentSuccess =>
      'Pozivnica je uspešno ponovo poslata';

  @override
  String get businessGymKeep => 'Zadrži';

  @override
  String get businessGymLastName => 'Prezime';

  @override
  String get businessGymMemberActions => 'Radnje za člana';

  @override
  String businessGymMembersTitle(String gym) {
    return '$gym — Članovi';
  }

  @override
  String get businessGymMembershipActions => 'Radnje za članarinu';

  @override
  String get businessGymMembershipAssigned => 'Članarina je dodeljena';

  @override
  String get businessGymMembershipFallback => 'Članarina';

  @override
  String get businessGymMembershipType => 'Vrsta članarine';

  @override
  String get businessGymMembershipTypeNotFound =>
      'Vrsta članarine nije pronađena za ovu teretanu';

  @override
  String get businessGymMemberships => 'Članarine';

  @override
  String businessGymMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meseci',
      few: '$months meseca',
      one: '$months mesec',
    );
    return '$_temp0';
  }

  @override
  String get businessGymNoMembersYet => 'Još nema članova';

  @override
  String businessGymNoMembershipAt(String gym) {
    return 'Nema članarine u teretani $gym';
  }

  @override
  String get businessGymNoMembershipTypes =>
      'Ova teretana još nema vrste članarina — prvo dodaj jednu.';

  @override
  String businessGymPlusMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '+$months meseci',
      few: '+$months meseca',
      one: '+$months mesec',
    );
    return '$_temp0';
  }

  @override
  String get businessGymRemove => 'Ukloni';

  @override
  String get businessGymRemoveFromGym => 'Ukloni iz teretane';

  @override
  String businessGymRemoveFromGymMessage(String name, String gym) {
    return 'Korisnik $name biće uklonjen iz teretane $gym.';
  }

  @override
  String get businessGymRemoveMemberMessage =>
      'Član će biti uklonjen iz ove teretane.';

  @override
  String get businessGymRemoveMemberTitle => 'Ukloniti člana?';

  @override
  String get businessGymResendInvite => 'Ponovo pošalji pozivnicu';

  @override
  String get businessGymRoleMember => 'Član';

  @override
  String get businessGymSendInvite => 'Pošalji pozivnicu';

  @override
  String get businessGymStatusActive => 'Aktivna';

  @override
  String get businessGymStatusCancelled => 'Otkazana';

  @override
  String get businessGymStatusExpired => 'Istekla';

  @override
  String businessGymTypePerMonth(String name, String price) {
    return '$name ($price/mes.)';
  }

  @override
  String get businessGymUsername => 'Korisničko ime';

  @override
  String get businessGymViewProgress => 'Pogledaj napredak';

  @override
  String get businessInvoiceStatusPaid => 'Plaćeno';

  @override
  String get businessInvoiceStatusUnpaid => 'Neplaćeno';

  @override
  String get businessInvoiceStatusVoid => 'Poništeno';

  @override
  String get businessItemTypeEquipment => 'Oprema';

  @override
  String get businessItemTypeGiftCard => 'Poklon kartica';

  @override
  String get businessItemTypeSupplement => 'Suplement';

  @override
  String get businessMgmtActiveMembership => 'Aktivna članarina';

  @override
  String get businessMgmtActiveUntil => 'Aktivan do';

  @override
  String get businessMgmtAddItem => 'Dodaj artikal';

  @override
  String get businessMgmtAddProductPhoto => 'Dodaj fotografiju proizvoda';

  @override
  String get businessMgmtAddType => 'Dodaj vrstu';

  @override
  String get businessMgmtAll => 'Sve';

  @override
  String get businessMgmtAllGyms => 'Sve teretane';

  @override
  String get businessMgmtAutoRenewOn => 'Automatsko obnavljanje uključeno';

  @override
  String get businessMgmtAutoRenewTurnedOff =>
      'Automatsko obnavljanje je isključeno';

  @override
  String get businessMgmtBillingHistory => 'Istorija plaćanja';

  @override
  String get businessMgmtBuyMembership => 'Kupi članarinu';

  @override
  String get businessMgmtClearDate => 'Obriši datum';

  @override
  String businessMgmtDeleteItemMessage(String name) {
    return 'Ukloniti „$name“ iz ove prodavnice?';
  }

  @override
  String get businessMgmtDeleteItemTitle => 'Obrisati artikal?';

  @override
  String businessMgmtDeleteMembershipTypeMessage(String name) {
    return 'Vrsta „$name“ biće obrisana. Postojeće članarine koje je koriste ostaju sačuvane.';
  }

  @override
  String get businessMgmtDeleteMembershipTypeTitle =>
      'Obrisati vrstu članarine?';

  @override
  String businessMgmtDeleteNamed(String name) {
    return 'Obriši $name';
  }

  @override
  String get businessMgmtDescriptionOptional => 'Opis (opciono)';

  @override
  String get businessMgmtEditItem => 'Izmeni artikal';

  @override
  String get businessMgmtEditMembershipType => 'Izmeni vrstu članarine';

  @override
  String businessMgmtEditNamed(String name) {
    return 'Izmeni $name';
  }

  @override
  String get businessMgmtExtendOrBuy => 'Produži ili kupi članarinu';

  @override
  String get businessMgmtGym => 'Teretana';

  @override
  String businessMgmtGymInvoicesTitle(String gymName) {
    return '$gymName — fakture';
  }

  @override
  String get businessMgmtInStock => 'Na stanju';

  @override
  String get businessMgmtInvalidNumber => 'Unesi ispravan broj';

  @override
  String get businessMgmtInvoice => 'Faktura';

  @override
  String get businessMgmtInvoiceMarkedPaid => 'Faktura označena kao plaćena';

  @override
  String get businessMgmtInvoiceMarkedUnpaid =>
      'Faktura označena kao neplaćena';

  @override
  String get businessMgmtInvoiceMarkedVoid => 'Faktura označena kao poništena';

  @override
  String get businessMgmtInvoicePaidThanks => 'Faktura je plaćena. Hvala!';

  @override
  String get businessMgmtInvoices => 'Fakture';

  @override
  String businessMgmtIssuedOn(String date) {
    return 'Izdata $date';
  }

  @override
  String get businessMgmtItemActive => 'Aktivan';

  @override
  String get businessMgmtItemInactive => 'Neaktivan';

  @override
  String get businessMgmtItems => 'Artikli';

  @override
  String get businessMgmtMarkPaid => 'Označi kao plaćenu';

  @override
  String get businessMgmtMarkUnpaid => 'Označi kao neplaćenu';

  @override
  String get businessMgmtMarkVoid => 'Označi kao poništenu';

  @override
  String get businessMgmtMembership => 'Članarina';

  @override
  String get businessMgmtMembershipExpired => 'Članarina je istekla';

  @override
  String get businessMgmtMembershipHistory => 'Istorija članarina';

  @override
  String businessMgmtMembershipTypesTitle(String gymName) {
    return '$gymName · vrste članarine';
  }

  @override
  String get businessMgmtMonthlyCost => 'Mesečna cena';

  @override
  String get businessMgmtName => 'Naziv';

  @override
  String get businessMgmtNewItem => 'Novi artikal';

  @override
  String get businessMgmtNewMembershipType => 'Nova vrsta članarine';

  @override
  String get businessMgmtNoActiveMembership => 'Nemaš aktivnu članarinu';

  @override
  String get businessMgmtNoExpiry => 'Bez isteka';

  @override
  String get businessMgmtNoInvoicesYet => 'Još nema faktura';

  @override
  String get businessMgmtNoItemsYet => 'Još nema artikala';

  @override
  String get businessMgmtNoMembershipBuyHint =>
      'Kupi članarinu u aplikaciji ili zamoli svoju teretanu da ti je podesi.';

  @override
  String get businessMgmtNoMembershipDeskHint =>
      'Zamoli svoju teretanu da ti podesi članarinu. Plaćanje se vrši na recepciji.';

  @override
  String get businessMgmtNoMembershipTypesYet => 'Još nema vrsta članarine';

  @override
  String get businessMgmtNoPaidInvoices => 'Nema plaćenih faktura';

  @override
  String get businessMgmtNoUnpaidInvoices => 'Nema neplaćenih faktura';

  @override
  String get businessMgmtNoVoidInvoices => 'Nema poništenih faktura';

  @override
  String get businessMgmtOrders => 'Porudžbine';

  @override
  String get businessMgmtOrdersSubtitle =>
      'Porudžbine kupaca, plaćanja i preuzimanja';

  @override
  String get businessMgmtOutOfStock => 'Nema na stanju';

  @override
  String businessMgmtPayNow(String amount) {
    return 'Plati sada · $amount';
  }

  @override
  String get businessMgmtPaymentsAtDesk =>
      'Članarine i fakture se plaćaju na recepciji tvoje teretane.';

  @override
  String businessMgmtPerMonth(String price) {
    return '$price mesečno';
  }

  @override
  String businessMgmtPerMonthShort(String price) {
    return '$price/mes.';
  }

  @override
  String get businessMgmtPickDate => 'Izaberi datum';

  @override
  String get businessMgmtPosts => 'Objave';

  @override
  String get businessMgmtPrice => 'Cena';

  @override
  String businessMgmtQuantity(int quantity) {
    return 'Na stanju: $quantity';
  }

  @override
  String get businessMgmtRenewMembership => 'Obnovi članarinu';

  @override
  String get businessMgmtRenewsMonthly =>
      'Automatski se obnavlja svakog meseca';

  @override
  String get businessMgmtSaveChanges => 'Sačuvaj izmene';

  @override
  String get businessMgmtTurnOff => 'Isključi';

  @override
  String get businessMgmtTurnOffAutoRenew => 'Isključi automatsko obnavljanje';

  @override
  String businessMgmtTurnOffAutoRenewMessage(String date) {
    return 'Članarina ostaje aktivna do $date i više neće biti naplaćivana.';
  }

  @override
  String get businessMgmtTurnOffAutoRenewTitle =>
      'Isključiti automatsko obnavljanje?';

  @override
  String get businessMgmtType => 'Vrsta';

  @override
  String get businessMgmtTypeActive => 'Aktivna';

  @override
  String get businessMgmtTypeInactive => 'Neaktivna';

  @override
  String get businessMgmtUnknownMember => 'Nepoznat član';

  @override
  String businessMgmtUnpaidSummary(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neplaćenih faktura',
      few: '$count neplaćene fakture',
      one: '$count neplaćena faktura',
    );
    return '$_temp0 · za plaćanje $amount';
  }

  @override
  String get businessOrderStatusCancelled => 'Otkazano';

  @override
  String get businessOrderStatusFulfilled => 'Isporučeno';

  @override
  String get businessOrderStatusPaid => 'Plaćeno';

  @override
  String get businessOrderStatusPending => 'Na čekanju';

  @override
  String get businessPaymentMethodCard => 'Kartica';

  @override
  String get businessPaymentMethodPayAtPickup => 'Plaćanje pri preuzimanju';

  @override
  String get businessPaymentStatusCancelled => 'Otkazano';

  @override
  String get businessPaymentStatusFailed => 'Neuspešno';

  @override
  String get businessPaymentStatusPaid => 'Plaćeno';

  @override
  String get businessPaymentStatusPending => 'Na čekanju';

  @override
  String get businessPaymentStatusRefunded => 'Refundirano';

  @override
  String get businessQuantityDecrease => 'Smanji količinu';

  @override
  String get businessQuantityIncrease => 'Povećaj količinu';

  @override
  String businessQuantityValue(int value) {
    return 'Količina $value';
  }

  @override
  String businessShopAddWithPrice(String price) {
    return 'Dodaj · $price';
  }

  @override
  String businessShopAddedToCart(int quantity, String name) {
    return 'Dodato u korpu: $quantity × $name';
  }

  @override
  String get businessShopAllStockInCart =>
      'Sve dostupne zalihe su već u tvojoj korpi';

  @override
  String businessShopAutoRenewExplanation(String price) {
    return 'Sada ti se naplaćuje $price, a zatim svakog meseca. Automatsko obnavljanje možeš isključiti bilo kada na stranici članarine.';
  }

  @override
  String businessShopAvailableUntil(String date) {
    return 'Dostupno do $date';
  }

  @override
  String get businessShopAwaitingCardPayment => 'Čeka se plaćanje karticom';

  @override
  String get businessShopAwaitingYourCardPayment =>
      'Ova porudžbina čeka tvoje plaćanje karticom.';

  @override
  String get businessShopBrowseShops => 'Pregledaj prodavnice';

  @override
  String get businessShopBuyAtFrontDesk =>
      'Kupi ili produži članarinu na recepciji svoje teretane.';

  @override
  String get businessShopBuyMembershipTitle => 'Kupi članarinu';

  @override
  String businessShopBuyerPickedUp(String name) {
    return 'Porudžbina je preuzeta (kupac: $name).';
  }

  @override
  String get businessShopCancelOrder => 'Otkaži porudžbinu';

  @override
  String get businessShopCancelOrderTitle => 'Otkazati ovu porudžbinu?';

  @override
  String businessShopCardOfAmountWillBeRefunded(String total) {
    return 'Plaćanje karticom od $total biće refundirano.';
  }

  @override
  String get businessShopCardPaymentHint =>
      'Platićeš bezbedno preko Stripe-a, a zatim preuzeti porudžbinu.';

  @override
  String get businessShopCardUnavailableNow =>
      'Plaćanje karticom trenutno nije dostupno. Možeš platiti pri preuzimanju.';

  @override
  String get businessShopCardUnavailablePayAtPickup =>
      'Plaćanje karticom još nije dostupno. Platićeš kada preuzmeš porudžbinu.';

  @override
  String get businessShopCardWillBeRefunded =>
      'Plaćanje karticom biće refundirano.';

  @override
  String get businessShopCart => 'Korpa';

  @override
  String get businessShopCartEmpty => 'Korpa je prazna';

  @override
  String get businessShopCartEmptyHint => 'Dodirni artikal da ga dodaš.';

  @override
  String businessShopCartTotal(String price) {
    return 'Korpa · $price';
  }

  @override
  String get businessShopChooseDifferentGym => 'Izaberi drugu teretanu';

  @override
  String get businessShopClearSearch => 'Obriši pretragu';

  @override
  String businessShopConfirmBuyerPaid(String name, String total) {
    return 'Potvrdi uplatu od $total (kupac: $name).';
  }

  @override
  String businessShopConfirmCustomerPaid(String total) {
    return 'Potvrdi da je kupac platio $total.';
  }

  @override
  String businessShopConfirmPaidAtCounter(String total) {
    return 'Potvrdi da je kupac platio $total na kasi.';
  }

  @override
  String get businessShopConfirmingPayment => 'Potvrđujemo tvoje plaćanje…';

  @override
  String get businessShopCouldNotOpenPaymentPage =>
      'Nije moguće otvoriti stranicu za plaćanje';

  @override
  String get businessShopCustomer => 'Kupac';

  @override
  String get businessShopCustomerPickedUp => 'Kupac je preuzeo porudžbinu.';

  @override
  String get businessShopCustomerPickedUpOrder =>
      'Kupac je preuzeo porudžbinu.';

  @override
  String get businessShopDecreaseQuantity => 'Smanji količinu';

  @override
  String get businessShopEmptyCart => 'Isprazni korpu';

  @override
  String get businessShopFilterAll => 'Sve';

  @override
  String businessShopFromPricePerMonth(String price) {
    return 'Od $price mesečno';
  }

  @override
  String businessShopInCartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikala u korpi',
      few: '$count artikla u korpi',
      one: '$count artikal u korpi',
    );
    return '$_temp0';
  }

  @override
  String businessShopInStock(int count) {
    return 'Na stanju: $count';
  }

  @override
  String businessShopInYourCart(int count) {
    return 'U tvojoj korpi: $count';
  }

  @override
  String get businessShopIncreaseQuantity => 'Povećaj količinu';

  @override
  String businessShopItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
    );
    return '$_temp0';
  }

  @override
  String get businessShopItems => 'Artikli';

  @override
  String get businessShopItemsBackInStock => 'Artikli se vraćaju na stanje.';

  @override
  String businessShopLeftCount(int count) {
    return 'Još $count';
  }

  @override
  String get businessShopLength => 'Trajanje';

  @override
  String get businessShopMarkAsFulfilledTitle => 'Označiti kao isporučeno?';

  @override
  String get businessShopMarkAsPaidTitle => 'Označiti kao plaćeno?';

  @override
  String get businessShopMarkFulfilled => 'Označi kao isporučeno';

  @override
  String get businessShopMarkPaid => 'Označi kao plaćeno';

  @override
  String get businessShopMembershipPaymentSuccess =>
      'Plaćanje uspešno. Tvoja članarina je aktivna!';

  @override
  String get businessShopMembershipType => 'Vrsta članarine';

  @override
  String get businessShopMyOrders => 'Moje porudžbine';

  @override
  String get businessShopNewOrdersHint =>
      'Nove porudžbine kupaca pojaviće se ovde.';

  @override
  String get businessShopNoGymSellsMemberships =>
      'Nijedna teretana još ne prodaje članarine u aplikaciji.';

  @override
  String get businessShopNoGymsMatch => 'Nijedna teretana ne odgovara pretrazi';

  @override
  String get businessShopNoMembershipsForSale => 'Nema članarina u prodaji';

  @override
  String businessShopNoOrdersWithStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'pending': 'Nema porudžbina na čekanju',
      'paid': 'Nema plaćenih porudžbina',
      'fulfilled': 'Nema isporučenih porudžbina',
      'cancelled': 'Nema otkazanih porudžbina',
      'other': 'Nema porudžbina',
    });
    return '$_temp0';
  }

  @override
  String get businessShopNoOrdersYet => 'Još nema porudžbina';

  @override
  String get businessShopNoOrdersYetMessage =>
      'Artikli koje poručiš iz prodavnice pojaviće se ovde.';

  @override
  String get businessShopNoProductsMatch =>
      'Nijedan artikal ne odgovara pretrazi';

  @override
  String get businessShopNoProductsYet => 'Ova prodavnica još nema artikala';

  @override
  String get businessShopNoShopsYet => 'Još nema prodavnica';

  @override
  String get businessShopNoShopsYetMessage =>
      'Prodavnice će se pojaviti ovde kada se otvore.';

  @override
  String get businessShopNotYet => 'Još nije';

  @override
  String get businessShopNote => 'Napomena';

  @override
  String get businessShopNoteForShop => 'Napomena za prodavnicu (opciono)';

  @override
  String businessShopOneTimeExplanation(String price, String gym) {
    return 'Jednokratna uplata od $price. Ako već imaš članarinu u teretani $gym, biće produžena.';
  }

  @override
  String get businessShopOnlinePaymentsUnavailable =>
      'Onlajn plaćanje nije dostupno';

  @override
  String get businessShopOrder => 'Porudžbina';

  @override
  String businessShopOrderIdStatusChanged(String status, String id) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'paid': 'Porudžbina $id je označena kao plaćena.',
      'fulfilled': 'Porudžbina $id je označena kao isporučena.',
      'cancelled': 'Porudžbina $id je otkazana.',
      'other': 'Porudžbina $id je ažurirana.',
    });
    return '$_temp0';
  }

  @override
  String get businessShopOrderPaymentSuccess =>
      'Plaćanje uspešno. Tvoja porudžbina je plaćena!';

  @override
  String businessShopOrderStatusChanged(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'paid': 'Porudžbina je označena kao plaćena.',
      'fulfilled': 'Porudžbina je označena kao isporučena.',
      'cancelled': 'Porudžbina je otkazana.',
      'other': 'Porudžbina je ažurirana.',
    });
    return '$_temp0';
  }

  @override
  String businessShopOrderWithId(String id) {
    return 'Porudžbina $id';
  }

  @override
  String get businessShopOrders => 'Porudžbine';

  @override
  String get businessShopOutOfStock => 'Nema na stanju';

  @override
  String businessShopPayAmount(String price) {
    return 'Plati $price';
  }

  @override
  String get businessShopPayByCard => 'Plati karticom';

  @override
  String businessShopPayNow(String price) {
    return 'Plati sada · $price';
  }

  @override
  String get businessShopPayment => 'Plaćanje';

  @override
  String get businessShopPaymentCancelled => 'Plaćanje otkazano';

  @override
  String get businessShopPaymentFailed =>
      'Plaćanje nije uspelo. Novac ti nije naplaćen.';

  @override
  String get businessShopPaymentNotConfirmedYet =>
      'Plaćanje još nije potvrđeno. Obavestićemo te kada bude gotovo.';

  @override
  String get businessShopPaymentRefunded => 'Novac je refundiran';

  @override
  String get businessShopPaymentStillProcessing =>
      'Tvoje plaćanje se još obrađuje. Obavestićemo te kada bude potvrđeno.';

  @override
  String get businessShopPaymentSuccessful => 'Plaćanje uspešno';

  @override
  String get businessShopPickupPaymentHint =>
      'Plati u prodavnici kada preuzmeš porudžbinu.';

  @override
  String businessShopPlaceOrderAndPay(String price) {
    return 'Poruči i plati $price';
  }

  @override
  String businessShopPlaceOrderTotal(String price) {
    return 'Poruči · $price';
  }

  @override
  String get businessShopPlanMonthlyAutoRenew =>
      'Mesečno, automatsko obnavljanje';

  @override
  String businessShopPlanMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meseci',
      few: '$months meseca',
      one: '$months mesec',
    );
    return '$_temp0';
  }

  @override
  String businessShopPriceEachLineTotal(String price, String total) {
    return '$price po komadu · $total';
  }

  @override
  String businessShopPricePerMonth(String price) {
    return '$price mesečno';
  }

  @override
  String businessShopProductCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artikala',
      few: '$count artikla',
      one: '$count artikal',
    );
    return '$_temp0';
  }

  @override
  String businessShopQuantityValue(int count) {
    return 'Količina: $count';
  }

  @override
  String get businessShopRefundDone => 'Plaćanje karticom je refundirano.';

  @override
  String get businessShopRefundFailed =>
      'Refundacija nije uspela. Refundiraj uplatu preko Stripe-a.';

  @override
  String get businessShopRefundManual => 'Refundiraj plaćanje karticom ručno.';

  @override
  String get businessShopRemove => 'Ukloni';

  @override
  String businessShopRemovedFromCart(String items) {
    return 'Uklonjeno iz korpe (više nije dostupno): $items';
  }

  @override
  String get businessShopSearchGyms => 'Pretraži teretane';

  @override
  String get businessShopSearchProducts => 'Pretraži artikle';

  @override
  String get businessShopShop => 'Prodavnica';

  @override
  String get businessShopSoldOut => 'Rasprodato';

  @override
  String get businessShopStatus => 'Status';

  @override
  String businessShopSubscribePerMonth(String price) {
    return 'Pretplati se · $price mesečno';
  }

  @override
  String get businessShopTimelinePlaced => 'Porudžbina kreirana';

  @override
  String get businessShopTotal => 'Ukupno';

  @override
  String get businessShopYourCart => 'Tvoja korpa';

  @override
  String get calendarCancelled => 'Otkazano';

  @override
  String calendarDayLabel(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
      zero: 'ništa zakazano',
    );
    return '$day, $_temp0';
  }

  @override
  String get calendarDone => 'Završeno';

  @override
  String get calendarGoToToday => 'Idi na danas';

  @override
  String calendarNextDay(String range) {
    return '$range (+1 dan)';
  }

  @override
  String get calendarNextWeek => 'Sledeća nedelja';

  @override
  String get calendarNothingOnDay => 'Ništa ovog dana';

  @override
  String calendarNow(String time) {
    return 'Sada, $time';
  }

  @override
  String get calendarPreviousWeek => 'Prethodna nedelja';

  @override
  String get challengeCancel => 'Otkaži';

  @override
  String get challengeCompleted => 'Završeno';

  @override
  String challengeCompletedOn(String date) {
    return 'Završeno $date';
  }

  @override
  String get challengeCreate => 'Novi izazov';

  @override
  String challengeCreatedBy(String name) {
    return 'Autor: $name';
  }

  @override
  String challengeDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count dana',
      few: 'Još $count dana',
      one: 'Još $count dan',
    );
    return '$_temp0';
  }

  @override
  String get challengeDelete => 'Obriši izazov';

  @override
  String challengeDeleteConfirm(String title) {
    return 'Obrisati „$title“? Briše se i napredak svih učesnika.';
  }

  @override
  String get challengeDeleted => 'Izazov je obrisan';

  @override
  String get challengeEdit => 'Izmeni izazov';

  @override
  String get challengeEnded => 'Završen';

  @override
  String challengeEndedOn(String date) {
    return 'Završen $date';
  }

  @override
  String get challengeFormCreate => 'Napravi izazov';

  @override
  String get challengeFormDates => 'Kada';

  @override
  String get challengeFormDescription => 'Opis (nije obavezno)';

  @override
  String get challengeFormEnds => 'Završava se';

  @override
  String get challengeFormEndsBeforeStart => 'Mora da se završi posle početka.';

  @override
  String get challengeFormEveryone => 'Svi na Gym Bro';

  @override
  String challengeFormLength(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      few: '$count dana',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String get challengeFormLocked =>
      'Kada izazov počne, ne mogu se menjati šta se računa i datum početka.';

  @override
  String challengeFormMembersOf(String gym) {
    return 'Članovi teretane $gym';
  }

  @override
  String get challengeFormMetric => 'Šta se računa';

  @override
  String challengeFormNotify(String gym) {
    return 'Članovi teretane $gym dobiće obaveštenje kada ga napraviš.';
  }

  @override
  String get challengeFormSave => 'Sačuvaj';

  @override
  String get challengeFormSaved => 'Izazov je sačuvan';

  @override
  String get challengeFormStarts => 'Počinje';

  @override
  String get challengeFormTarget => 'Cilj';

  @override
  String get challengeFormTargetInvalid => 'Unesi ceo broj veći od 0';

  @override
  String get challengeFormTitle => 'Naziv';

  @override
  String get challengeFormTitleHint => 'npr. 30 dana gvožđa';

  @override
  String get challengeFormTitleRequired => 'Daj mu naziv';

  @override
  String get challengeFormTooLong => 'Izazov traje najviše godinu dana.';

  @override
  String get challengeFormWho => 'Za koga je';

  @override
  String challengeGoal(String goal) {
    return 'Cilj: $goal';
  }

  @override
  String get challengeGoalReached => 'Cilj ostvaren!';

  @override
  String get challengeHowItCounts => 'Šta se računa';

  @override
  String challengeHubIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Učestvuješ u $count izazova',
      one: 'Učestvuješ u 1 izazovu',
    );
    return '$_temp0';
  }

  @override
  String get challengeHubNone => 'Pridruži se izazovu, osvoji medalje';

  @override
  String challengeHubOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count otvorenih za prijavu',
      one: '1 otvoren za prijavu',
      zero: 'Novi svakog meseca',
    );
    return '$_temp0';
  }

  @override
  String get challengeHubTitle => 'Izazovi';

  @override
  String get challengeJoin => 'Pridruži se';

  @override
  String get challengeJoinChallenge => 'Pridruži se izazovu';

  @override
  String get challengeJoined => 'Unutra si! Idemo 💪';

  @override
  String get challengeJustCompleted => 'Izazov završen! 🏅';

  @override
  String get challengeJustCompletedBody =>
      'Rasturio si. Medalja je sada na tvom profilu.';

  @override
  String get challengeLastDay => 'Poslednji dan';

  @override
  String get challengeLeaderboard => 'Rang lista';

  @override
  String get challengeLeaderboardEmpty =>
      'Na listi još nema nikoga. Pridruži se i preuzmi vođstvo.';

  @override
  String get challengeLeave => 'Napusti izazov';

  @override
  String challengeLeaveConfirm(String title) {
    return 'Napustiti „$title“? Možeš ponovo da se pridružiš dok traje.';
  }

  @override
  String challengeMedalsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medalja',
      few: '$count medalje',
      one: '$count medalja',
    );
    return '$_temp0';
  }

  @override
  String get challengeMedalsPrivate =>
      'Ovaj nalog je privatan. Zaprati ga da vidiš medalje.';

  @override
  String get challengeMedalsTitle => 'Medalje iz izazova';

  @override
  String get challengeMetricActiveDays => 'Aktivni dani';

  @override
  String get challengeMetricCheckIns => 'Dolasci';

  @override
  String get challengeMetricMinutes => 'Minuti';

  @override
  String get challengeMetricVolume => 'Podignuta težina';

  @override
  String get challengeMetricWorkouts => 'Treninzi';

  @override
  String challengeMonthlyActiveDaysDescription(String month, int count) {
    return 'Treniraj $count različitih dana u mesecu $month.';
  }

  @override
  String challengeMonthlyActiveDaysTitle(String month, int count) {
    return 'Aktivan $month: $count dana';
  }

  @override
  String challengeMonthlyWorkoutsDescription(String month, int count) {
    return 'Završi $count treninga u mesecu $month. Računa se svaki trening, u teretani ili kod kuće.';
  }

  @override
  String challengeMonthlyWorkoutsTitle(String month, int count) {
    return '$month grind: $count treninga';
  }

  @override
  String get challengeMuteDescription =>
      'Završeni izazovi, novi izazovi u tvojim teretanama i godišnji pregled.';

  @override
  String get challengeMuteLabel => 'Izazovi i Wrapped';

  @override
  String challengeParticipants(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osoba',
      few: '$count osobe',
      one: '$count osoba',
      zero: 'Još niko',
    );
    return '$_temp0';
  }

  @override
  String get challengePlatform => 'Gym Bro';

  @override
  String get challengeRuleActiveDays =>
      'Svaki dan sa završenim treningom računa se jednom.';

  @override
  String challengeRuleCheckIns(String gym) {
    return 'Svaki dan kada se prijaviš u $gym računa se jednom.';
  }

  @override
  String get challengeRuleMinutes =>
      'Računaju se minuti završenih treninga, najviše 4 sata po treningu.';

  @override
  String get challengeRuleVolume =>
      'Računa se težina × ponavljanja svake upisane serije.';

  @override
  String get challengeRuleWindow =>
      'Računaju se treninzi od početka izazova, i oni pre nego što si se pridružio.';

  @override
  String get challengeRuleWorkouts =>
      'Računa se svaki završen trening sa bar jednom upisanom serijom. Upiši ga najkasnije do kraja sledećeg dana.';

  @override
  String challengeStartsIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Počinje za $count dana',
      few: 'Počinje za $count dana',
      one: 'Počinje za $count dan',
    );
    return '$_temp0';
  }

  @override
  String get challengeStartsTomorrow => 'Počinje sutra';

  @override
  String challengeToGo(String amount) {
    return 'Još $amount';
  }

  @override
  String challengeUnitActiveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'aktivnih dana',
      few: 'aktivna dana',
      one: 'aktivan dan',
    );
    return '$_temp0';
  }

  @override
  String challengeUnitCheckIns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dolazaka',
      few: 'dolaska',
      one: 'dolazak',
    );
    return '$_temp0';
  }

  @override
  String get challengeUnitMinutes => 'min';

  @override
  String challengeUnitWorkouts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'treninga',
      few: 'treninga',
      one: 'trening',
    );
    return '$_temp0';
  }

  @override
  String get challengeUpcoming => 'Uskoro';

  @override
  String challengeYourRank(int rank) {
    return 'Ti si #$rank';
  }

  @override
  String get challengesEmptyJoin =>
      'Trenutno nema otvorenih izazova. Novi počinju svakog meseca.';

  @override
  String get challengesEmptyMedals => 'Završi izazov i osvoji prvu medalju.';

  @override
  String get challengesEmptyMine =>
      'Još nisi ni u jednom izazovu. Izaberi jedan i kreni.';

  @override
  String get challengesLoadFailed => 'Nije moguće učitati izazove.';

  @override
  String get challengesRetry => 'Pokušaj ponovo';

  @override
  String get challengesTabJoin => 'Pridruži se';

  @override
  String get challengesTabMedals => 'Medalje';

  @override
  String get challengesTabMine => 'Moji';

  @override
  String get challengesTitle => 'Izazovi';

  @override
  String get chatAccept => 'Prihvati';

  @override
  String chatAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodaj $count osoba',
      few: 'Dodaj $count osobe',
      one: 'Dodaj 1 osobu',
    );
    return '$_temp0';
  }

  @override
  String get chatAddPeople => 'Dodaj ljude';

  @override
  String get chatAddPeopleTitle => 'Dodaj ljude';

  @override
  String get chatAlreadyMember => 'Već je u grupi';

  @override
  String get chatArchive => 'Arhiviraj';

  @override
  String get chatArchived => 'Arhivirano';

  @override
  String get chatArchivedSnack => 'Čet je arhiviran';

  @override
  String get chatArchivedTitle => 'Arhivirani četovi';

  @override
  String get chatAttach => 'Priloži';

  @override
  String get chatBlock => 'Blokiraj';

  @override
  String get chatBlockConfirmBody =>
      'Neće moći da vam pišu niti da pronađu vaš profil. Neće biti obavešteni da ste ih blokirali.';

  @override
  String chatBlockConfirmTitle(String name) {
    return 'Blokirati korisnika $name?';
  }

  @override
  String chatBlockedSnack(String name) {
    return 'Korisnik $name je blokiran';
  }

  @override
  String get chatCancel => 'Otkaži';

  @override
  String get chatClearChat => 'Očisti čet';

  @override
  String get chatClearChatConfirm =>
      'Obrisati istoriju ovog četa samo za vas? Ostali je i dalje vide.';

  @override
  String get chatCleared => 'Čet je očišćen';

  @override
  String get chatCopied => 'Kopirano';

  @override
  String get chatCopy => 'Kopiraj';

  @override
  String get chatCreateGroup => 'Napravi grupu';

  @override
  String get chatDeleteChat => 'Obriši čet';

  @override
  String get chatDeleteChatConfirm =>
      'Obrisati ovaj čet? Briše se samo kod vas — druga osoba ga i dalje vidi.';

  @override
  String get chatDeleteGroup => 'Obriši grupu';

  @override
  String chatDeleteGroupConfirm(String title) {
    return 'Obrisati „$title” za sve? Ovo se ne može opozvati.';
  }

  @override
  String get chatEditGroup => 'Izmeni grupu';

  @override
  String get chatEdited => 'Izmenjeno';

  @override
  String get chatEditingMessage => 'Izmena poruke';

  @override
  String get chatEmptyArchived => 'Nema arhiviranih četova';

  @override
  String get chatEmptyInbox => 'Još nema četova';

  @override
  String get chatEmptyInboxHint => 'Započnite razgovor sa ekipom iz teretane.';

  @override
  String get chatEmptyRequests => 'Nema zahteva za poruke';

  @override
  String get chatEmptyRequestsHint =>
      'Ovde stižu poruke od ljudi koji vam ne mogu pisati direktno.';

  @override
  String get chatFailed => 'Nije poslato · Dodirnite za ponovni pokušaj';

  @override
  String get chatFollowingSection => 'Pratite';

  @override
  String get chatForward => 'Prosledi';

  @override
  String get chatForwardTitle => 'Prosledi';

  @override
  String get chatForwarded => 'Prosleđeno';

  @override
  String get chatGroupDescription => 'Opis';

  @override
  String get chatGroupFallback => 'Grupni čet';

  @override
  String get chatGroupInfo => 'Podaci o grupi';

  @override
  String get chatGroupName => 'Naziv grupe';

  @override
  String get chatGroupNameHint => 'Dajte grupi naziv (opciono)';

  @override
  String get chatGroupRequestBanner => 'Dodati ste u ovu grupu';

  @override
  String get chatGroupRequestHint =>
      'Prihvatite da biste se pridružili razgovoru.';

  @override
  String get chatInboxTitle => 'Poruke';

  @override
  String get chatInvited => 'Pozvan/a';

  @override
  String get chatJumpToLatest => 'Na najnovije';

  @override
  String get chatLeaveGroup => 'Napusti grupu';

  @override
  String chatLeaveGroupConfirm(String title) {
    return 'Napustiti „$title”? Nećete više dobijati poruke iz ove grupe.';
  }

  @override
  String get chatMakeAdmin => 'Postavi za admina';

  @override
  String get chatMakeOwner => 'Postavi za vlasnika grupe';

  @override
  String chatMakeOwnerConfirm(String name) {
    return 'Postaviti korisnika $name za vlasnika grupe? Vi ostajete admin.';
  }

  @override
  String get chatMarkRead => 'Označi kao pročitano';

  @override
  String get chatMediaAudio => '🎤 Audio';

  @override
  String get chatMediaFile => '📎 Fajl';

  @override
  String get chatMediaPhoto => '📷 Fotografija';

  @override
  String get chatMediaVideo => '🎥 Video';

  @override
  String chatMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova',
      few: '$count člana',
      one: '1 član',
    );
    return '$_temp0';
  }

  @override
  String get chatMembersTitle => 'Članovi';

  @override
  String get chatMessageHint => 'Poruka…';

  @override
  String get chatMessageMember => 'Poruka';

  @override
  String get chatMessageUnsent => 'Poruka je povučena';

  @override
  String get chatMoreOptions => 'Još opcija';

  @override
  String get chatMute => 'Isključi obaveštenja';

  @override
  String get chatMutedSnack => 'Obaveštenja su isključena';

  @override
  String get chatNewMessage => 'Nova poruka';

  @override
  String get chatNoAudio => 'Još nema audio snimaka';

  @override
  String get chatNoFiles => 'Još nema fajlova';

  @override
  String get chatNoMedia => 'Još nema fotografija ni video snimaka';

  @override
  String get chatNoPeopleFound => 'Nema pronađenih osoba';

  @override
  String chatNoResults(String query) {
    return 'Nijedan čet ne odgovara pojmu „$query”';
  }

  @override
  String chatNoteRepliedPreview(String text) {
    return 'Odgovor na belešku: $text';
  }

  @override
  String get chatNoteRepliedTheirs => 'Odgovorio/la si na njihovu belešku';

  @override
  String get chatNoteRepliedYours => 'Odgovor na tvoju belešku';

  @override
  String get chatNotesAudienceCloseFriends => 'Bliski prijatelji';

  @override
  String get chatNotesAudienceLabel => 'Podeli sa';

  @override
  String get chatNotesAudienceMutuals => 'Pratioci koje i ti pratiš';

  @override
  String get chatNotesDelete => 'Obriši belešku';

  @override
  String get chatNotesDeleted => 'Beleška je obrisana';

  @override
  String get chatNotesEditorTitle => 'Tvoja beleška';

  @override
  String get chatNotesHint => 'Podeli misao…';

  @override
  String get chatNotesLeaveNote => 'Ostavi belešku';

  @override
  String chatNotesOf(String name) {
    return 'Beleška: $name';
  }

  @override
  String get chatNotesOpenChat => 'Otvori čet';

  @override
  String chatNotesReplyHint(String name) {
    return 'Odgovori korisniku $name…';
  }

  @override
  String get chatNotesReplySent => 'Odgovor je poslat';

  @override
  String get chatNotesShare => 'Podeli';

  @override
  String get chatNotesShared => 'Beleška je podeljena';

  @override
  String get chatNotesVisibleFor =>
      'Beleške se prikazuju iznad poruka 24 sata.';

  @override
  String get chatNotesYourNote => 'Tvoja beleška';

  @override
  String get chatOpenFile => 'Otvori fajl';

  @override
  String get chatOriginalNotFound => 'Originalna poruka nije pronađena';

  @override
  String get chatPause => 'Pauziraj';

  @override
  String chatPeopleAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodato je $count osoba',
      few: 'Dodate su $count osobe',
      one: 'Dodata je 1 osoba',
    );
    return '$_temp0';
  }

  @override
  String get chatPhotoMessage => 'Fotografija';

  @override
  String get chatPin => 'Zakači';

  @override
  String get chatPinLimit => 'Možeš zakačiti najviše 3 četa';

  @override
  String get chatPinned => 'Zakačeno';

  @override
  String get chatPinnedSnack => 'Čet je zakačen';

  @override
  String get chatPlay => 'Pusti';

  @override
  String chatPreviewSender(String name, String text) {
    return '$name: $text';
  }

  @override
  String chatPreviewYou(String text) {
    return 'Vi: $text';
  }

  @override
  String get chatReactions => 'Reakcije';

  @override
  String get chatRemoveAdmin => 'Ukloni kao admina';

  @override
  String get chatRemoveAttachment => 'Ukloni';

  @override
  String get chatRemoveMember => 'Ukloni iz grupe';

  @override
  String chatRemoveMemberConfirm(String name) {
    return 'Ukloniti korisnika $name iz grupe?';
  }

  @override
  String get chatRemoveMessage => 'Ukloni za sve';

  @override
  String get chatReply => 'Odgovori';

  @override
  String chatReplyingTo(String name) {
    return 'Odgovor za $name';
  }

  @override
  String get chatReplyingToYourself => 'Odgovor na sopstvenu poruku';

  @override
  String get chatReport => 'Prijavi';

  @override
  String get chatReportHarassment => 'Uznemiravanje ili maltretiranje';

  @override
  String get chatReportImpersonation => 'Lažno predstavljanje';

  @override
  String get chatReportInappropriate => 'Neprikladan sadržaj';

  @override
  String get chatReportOther => 'Nešto drugo';

  @override
  String get chatReportSent => 'Hvala — pregledaćemo prijavu.';

  @override
  String get chatReportSpam => 'Spam';

  @override
  String get chatReportTitle => 'Zašto prijavljujete?';

  @override
  String chatRequestBanner(String name) {
    return '$name želi da vam piše';
  }

  @override
  String get chatRequestBannerHint =>
      'Neće znati da ste videli poruku dok ne prihvatite.';

  @override
  String get chatRoleAdmin => 'Admin';

  @override
  String get chatRoleOwner => 'Vlasnik';

  @override
  String get chatSaveEdit => 'Sačuvaj';

  @override
  String chatSayHi(String name) {
    return 'Pozdravite osobu $name 👋';
  }

  @override
  String get chatSayHiGroup => 'Pozdravite grupu 👋';

  @override
  String get chatSearchHint => 'Pretraga';

  @override
  String get chatSearchPeople => 'Pretraži ljude';

  @override
  String get chatSeen => 'Viđeno';

  @override
  String get chatSelected => 'Izabrano';

  @override
  String get chatSend => 'Pošalji';

  @override
  String get chatSending => 'Šalje se…';

  @override
  String get chatSent => 'Poslato';

  @override
  String get chatSharedMedia => 'Mediji, fajlovi i audio';

  @override
  String get chatSomeone => 'Neko';

  @override
  String get chatStartChat => 'Ćaskaj';

  @override
  String get chatSuggestedSection => 'Predlozi';

  @override
  String chatSysAdded(String who, String name, String targets) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Dodali ste: $targets',
      'other': '$name je dodao/la: $targets',
    });
    return '$_temp0';
  }

  @override
  String chatSysCreated(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Napravili ste grupu',
      'other': '$name je napravio/la grupu',
    });
    return '$_temp0';
  }

  @override
  String chatSysLeft(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Napustili ste grupu',
      'other': '$name je napustio/la grupu',
    });
    return '$_temp0';
  }

  @override
  String chatSysMadeAdmin(String who, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Postavili ste za admina: $target',
      'other': '$name je postavio/la za admina: $target',
    });
    return '$_temp0';
  }

  @override
  String chatSysMadeOwner(String who, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Postavili ste za vlasnika grupe: $target',
      'other': '$name je postavio/la za vlasnika grupe: $target',
    });
    return '$_temp0';
  }

  @override
  String chatSysNameCleared(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Uklonili ste naziv grupe',
      'other': '$name je uklonio/la naziv grupe',
    });
    return '$_temp0';
  }

  @override
  String chatSysPhoto(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Promenili ste fotografiju grupe',
      'other': '$name je promenio/la fotografiju grupe',
    });
    return '$_temp0';
  }

  @override
  String chatSysRemoved(String who, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Uklonili ste: $target',
      'other': '$name je uklonio/la: $target',
    });
    return '$_temp0';
  }

  @override
  String chatSysRemovedAdmin(String who, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Uklonili ste kao admina: $target',
      'other': '$name je uklonio/la kao admina: $target',
    });
    return '$_temp0';
  }

  @override
  String chatSysRenamed(String who, String name, String title) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Nazvali ste grupu „$title”',
      'other': '$name je nazvao/la grupu „$title”',
    });
    return '$_temp0';
  }

  @override
  String chatSysUpdated(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'me': 'Ažurirali ste grupu',
      'other': '$name je ažurirao/la grupu',
    });
    return '$_temp0';
  }

  @override
  String get chatTabAudio => 'Audio';

  @override
  String get chatTabChats => 'Četovi';

  @override
  String get chatTabFiles => 'Fajlovi';

  @override
  String get chatTabMedia => 'Mediji';

  @override
  String get chatTabRequests => 'Zahtevi';

  @override
  String get chatTapToRemove => 'Dodirnite za uklanjanje';

  @override
  String get chatTo => 'Za:';

  @override
  String get chatUnarchive => 'Vrati iz arhive';

  @override
  String get chatUnarchivedSnack => 'Čet je vraćen u prijemno sanduče';

  @override
  String get chatUndo => 'Opozovi';

  @override
  String get chatUnmute => 'Uključi obaveštenja';

  @override
  String get chatUnmutedSnack => 'Obaveštenja su uključena';

  @override
  String get chatUnpin => 'Otkači';

  @override
  String get chatUnpinnedSnack => 'Čet je otkačen';

  @override
  String chatUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nepročitanih poruka',
      few: '$count nepročitane poruke',
      one: '1 nepročitana poruka',
    );
    return '$_temp0';
  }

  @override
  String get chatUnsend => 'Povuci poruku';

  @override
  String get chatUnsendConfirmBody => 'Biće uklonjena za sve u ovom četu.';

  @override
  String get chatUnsendConfirmTitle => 'Povući poruku?';

  @override
  String get chatVideoMessage => 'Video';

  @override
  String get chatViewProfile => 'Pogledaj profil';

  @override
  String get chatVoiceCancel => 'Odbaci snimak';

  @override
  String get chatVoiceFailed => 'Snimanje zvuka nije uspelo';

  @override
  String get chatVoiceMessage => 'Glasovna poruka';

  @override
  String get chatVoicePermission =>
      'Dozvoli pristup mikrofonu da bi snimao/la glasovne poruke.';

  @override
  String get chatVoicePreview => '🎤 Glasovna poruka';

  @override
  String get chatVoiceRecord => 'Snimi glasovnu poruku';

  @override
  String get chatVoiceRecording => 'Snimanje';

  @override
  String get chatVoiceSend => 'Pošalji glasovnu poruku';

  @override
  String get chatVoiceTooShort => 'Snimak je prekratak';

  @override
  String get chatYesterday => 'Juče';

  @override
  String get chatYou => 'Vi';

  @override
  String get chatYouObject => 'vas';

  @override
  String get classCalendarAccept => 'Prihvati';

  @override
  String classCalendarBookedOf(int booked, int capacity) {
    return 'Rezervisano $booked od $capacity';
  }

  @override
  String classCalendarDayLabel(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count časova',
      few: '$count časa',
      one: '$count čas',
      zero: 'nema časova',
    );
    return '$day, $_temp0';
  }

  @override
  String get classCalendarDecline => 'Odbij';

  @override
  String get classCalendarInviteDeclined => 'Poziv odbijen';

  @override
  String classCalendarInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poziva',
      few: '$count poziva',
      one: '$count poziv',
    );
    return '$_temp0';
  }

  @override
  String classCalendarJoined(String title) {
    return 'Upisan/a si: $title. Termini su u tvom rasporedu.';
  }

  @override
  String get classCalendarNothingOnDay => 'Nema časova ovog dana';

  @override
  String get classCalendarOnlyMine => 'Samo moji';

  @override
  String classCalendarTrainerAccepted(String name) {
    return '$name je sada tvoj trener';
  }

  @override
  String classCalendarTrainerInvite(String name) {
    return '$name želi da te trenira';
  }

  @override
  String get classCalendarTrainerInviteHint =>
      'Prihvati da bi mogao/la da ti planira časove i treninge.';

  @override
  String classCalendarWaitlistShort(int count) {
    return '+$count čeka';
  }

  @override
  String get classSeriesActive => 'Aktivan';

  @override
  String get classSeriesActiveHint => 'Novi termini se stalno dodaju.';

  @override
  String get classSeriesAddTime => 'Dodaj vreme';

  @override
  String get classSeriesCancelInvite => 'Otkaži poziv';

  @override
  String get classSeriesCancelInviteMessage => 'Više neće moći da ga prihvate.';

  @override
  String classSeriesCancelInviteTitle(String name) {
    return 'Otkazati poziv za: $name?';
  }

  @override
  String get classSeriesCapacity => 'Mesta po terminu';

  @override
  String get classSeriesCapacityInvalid => 'Između 1 i 1000';

  @override
  String get classSeriesClearEndDate => 'Ukloni datum završetka';

  @override
  String get classSeriesCreate => 'Napravi čas';

  @override
  String get classSeriesCreateOne => 'Napravi čas';

  @override
  String get classSeriesCreated => 'Čas je napravljen';

  @override
  String get classSeriesDate => 'Datum';

  @override
  String get classSeriesDescription => 'Opis (opciono)';

  @override
  String classSeriesDoneCount(int count) {
    return 'Održano: $count';
  }

  @override
  String get classSeriesDuration => 'Trajanje (minuti)';

  @override
  String get classSeriesDurationInvalid => 'Između 5 i 1440 minuta';

  @override
  String get classSeriesEdit => 'Izmeni čas';

  @override
  String get classSeriesEmptyMessage =>
      'Napravi čas sa rasporedom. Njegovi termini se pojavljuju u tvom kalendaru 90 dana unapred.';

  @override
  String get classSeriesEmptyTitle => 'Još nema časova';

  @override
  String get classSeriesEndBeforeStart =>
      'Datum završetka ne može biti pre početka';

  @override
  String get classSeriesEnds => 'Završava se';

  @override
  String get classSeriesEveryDay => 'Svaki dan';

  @override
  String get classSeriesGym => 'Teretana';

  @override
  String classSeriesInClass(int count) {
    return 'U času: $count';
  }

  @override
  String get classSeriesInvite => 'Pozovi';

  @override
  String get classSeriesInviteAgain => 'Pozovi ponovo';

  @override
  String get classSeriesInviteHint =>
      'Kad prihvate poziv, svi termini im se pojavljuju u rasporedu.';

  @override
  String classSeriesInviteSent(String name) {
    return 'Poziv je poslat: $name';
  }

  @override
  String classSeriesInviteTitle(String title) {
    return 'Poziv na čas $title';
  }

  @override
  String classSeriesInvitedCount(int count) {
    return 'Pozvano: $count';
  }

  @override
  String get classSeriesLocation => 'Mesto (opciono)';

  @override
  String get classSeriesLocationHint => 'npr. Sala A';

  @override
  String get classSeriesMore => 'Još';

  @override
  String classSeriesNameYou(String name) {
    return '$name (ti)';
  }

  @override
  String get classSeriesNew => 'Novi čas';

  @override
  String classSeriesNext(String when) {
    return 'Sledeći: $when';
  }

  @override
  String get classSeriesNoEndDate => 'Bez datuma završetka';

  @override
  String get classSeriesNoEndDateHint =>
      'Traje dok ga ne zaustaviš. Termini se pojavljuju 90 dana unapred.';

  @override
  String get classSeriesNoGyms => 'Nema teretana u kojima treniraš';

  @override
  String get classSeriesNoGymsMessage =>
      'Kada te teretana doda kao trenera, moći ćeš tamo da praviš časove.';

  @override
  String get classSeriesNoPeople =>
      'Još nikoga. Pozovi svoje klijente, pratioce ili članove teretane.';

  @override
  String get classSeriesNoSessionsSoon => 'Nema termina u naredne dve nedelje.';

  @override
  String get classSeriesNoTrainer => 'Bez trenera';

  @override
  String get classSeriesNoUpcoming => 'Nema predstojećih termina';

  @override
  String classSeriesOnceOn(String date) {
    return 'Jednom, $date';
  }

  @override
  String get classSeriesOpenTimetable => 'Raspored časa';

  @override
  String get classSeriesOpenTimetableHint => 'Svi termini, osobe i pozivi';

  @override
  String get classSeriesPause => 'Pauziraj';

  @override
  String get classSeriesPauseMessage =>
      'Predstojeći termini se otkazuju, a prijavljene osobe dobijaju obaveštenje. Kad ga ponovo pokreneš, termini se vraćaju.';

  @override
  String get classSeriesPauseTitle => 'Pauzirati ovaj čas?';

  @override
  String get classSeriesPausedDone => 'Čas je pauziran';

  @override
  String get classSeriesPausedHint => 'Dok je pauziran, nema termina.';

  @override
  String get classSeriesPeople => 'Osobe';

  @override
  String get classSeriesPickWeekday => 'Izaberi bar jedan dan';

  @override
  String get classSeriesRemove => 'Ukloni sa časa';

  @override
  String get classSeriesRemoveMessage =>
      'Njihovi predstojeći termini ovog časa se otkazuju.';

  @override
  String classSeriesRemoveTime(String time) {
    return 'Ukloni $time';
  }

  @override
  String classSeriesRemoveTitle(String name) {
    return 'Ukloniti: $name?';
  }

  @override
  String classSeriesRemoved(String name) {
    return 'Uklonjeno: $name';
  }

  @override
  String get classSeriesRepeat => 'Ponavljanje';

  @override
  String get classSeriesRepeatDaily => 'Dnevno';

  @override
  String get classSeriesRepeatOnce => 'Jednom';

  @override
  String get classSeriesRepeatWeekly => 'Nedeljno';

  @override
  String get classSeriesResumedDone => 'Čas je ponovo aktivan';

  @override
  String get classSeriesSave => 'Sačuvaj';

  @override
  String get classSeriesSaved => 'Čas je izmenjen';

  @override
  String get classSeriesSetEndDate => 'Postavi datum završetka';

  @override
  String classSeriesSpots(int count) {
    return 'Mesta po terminu: $count';
  }

  @override
  String get classSeriesStarts => 'Počinje';

  @override
  String get classSeriesStateActive => 'Aktivan';

  @override
  String get classSeriesStateEnded => 'Završen';

  @override
  String get classSeriesStatePaused => 'Pauziran';

  @override
  String get classSeriesStatusAccepted => 'U času';

  @override
  String get classSeriesStatusDeclined => 'Odbio/la';

  @override
  String get classSeriesStatusPending => 'Pozvan/a';

  @override
  String get classSeriesTimes => 'Vremena početka';

  @override
  String get classSeriesTimesHint =>
      'Dodaj svako vreme kada se čas održava tokom dana.';

  @override
  String get classSeriesTimesMax => 'Najviše 12 vremena početka dnevno';

  @override
  String get classSeriesTimesRequired => 'Dodaj bar jedno vreme početka';

  @override
  String get classSeriesTimetable => 'Raspored';

  @override
  String get classSeriesTimetableChangeConfirm => 'Promeni';

  @override
  String get classSeriesTimetableChangeMessage =>
      'Predstojeći termini koji se više ne uklapaju se otkazuju, a prijavljene osobe dobijaju obaveštenje. Novi termini se dodaju svima u času.';

  @override
  String get classSeriesTimetableChangeTitle => 'Promeniti raspored?';

  @override
  String classSeriesTimezone(String zone) {
    return 'Vremena su po zoni $zone';
  }

  @override
  String get classSeriesTitle => 'Naziv';

  @override
  String get classSeriesTitleHint => 'npr. Jutarnji HIIT';

  @override
  String get classSeriesTitleRequired => 'Daj času naziv';

  @override
  String get classSeriesTrainer => 'Trener';

  @override
  String classSeriesUpcomingCount(int count) {
    return 'Predstoji: $count';
  }

  @override
  String get classSeriesUpcomingSessions => 'Predstojeći termini';

  @override
  String get classSeriesWeekdays => 'Ovim danima';

  @override
  String get classSeriesYou => 'Ti';

  @override
  String get closeFriendsPageAdd => 'Dodaj u bliske prijatelje';

  @override
  String get closeFriendsPageEmpty =>
      'Još nikog nema. Dodirni zvezdicu pored pratioca da ga dodaš.';

  @override
  String get closeFriendsPageFollowers => 'Tvoji pratioci';

  @override
  String get closeFriendsPageInfo =>
      'Samo ti vidiš svoju listu bliskih prijatelja — niko ne dobija obaveštenje kada ga dodaš ili ukloniš. Priče koje podeliš bliskim prijateljima vide samo oni, sa zelenim prstenom.';

  @override
  String closeFriendsPageListTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tvoja lista · $count osoba',
      few: 'Tvoja lista · $count osobe',
      one: 'Tvoja lista · 1 osoba',
      zero: 'Tvoja lista',
    );
    return '$_temp0';
  }

  @override
  String get closeFriendsPageNoFollowers =>
      'Još nemaš pratioce koje možeš da dodaš.';

  @override
  String get closeFriendsPageNoMatch =>
      'Nijedan pratilac ne odgovara pretrazi.';

  @override
  String get closeFriendsPageRemove => 'Ukloni iz bliskih prijatelja';

  @override
  String get closeFriendsPageSearchHint => 'Pretraži pratioce';

  @override
  String get closeFriendsPageTitle => 'Bliski prijatelji';

  @override
  String get commonBack => 'Nazad';

  @override
  String get commonCancel => 'Otkaži';

  @override
  String get commonClose => 'Zatvori';

  @override
  String get commonConfirm => 'Potvrdi';

  @override
  String get commonDelete => 'Obriši';

  @override
  String get commonEdit => 'Izmeni';

  @override
  String get commonLoading => 'Učitavanje…';

  @override
  String get commonNo => 'Ne';

  @override
  String get commonOk => 'U redu';

  @override
  String get commonRequired => 'Obavezno polje';

  @override
  String get commonRetry => 'Pokušaj ponovo';

  @override
  String get commonSave => 'Sačuvaj';

  @override
  String get commonSearch => 'Pretraga';

  @override
  String get commonSomethingWentWrong => 'Nešto nije u redu';

  @override
  String get commonToday => 'Danas';

  @override
  String get commonYes => 'Da';

  @override
  String get customersAdd => 'Dodaj klijenta';

  @override
  String get customersAddPickerHint =>
      'Tvoji pratioci, članovi teretana u kojima treniraš i osobe koje si ranije pozvao/la.';

  @override
  String get customersAddPickerTitle => 'Dodaj klijenta';

  @override
  String customersAdded(String name) {
    return '$name je pozvan/a da ti bude klijent';
  }

  @override
  String get customersCancelInvite => 'Otkaži poziv';

  @override
  String get customersChooseClassesHint =>
      'Nije obavezno. Svaki poziv na čas prihvataju sami, a ovo možeš kasnije da promeniš.';

  @override
  String customersChooseClassesTitle(String name) {
    return 'Pozovi $name na časove?';
  }

  @override
  String get customersClassDeclined => 'Odbio/la';

  @override
  String get customersClassIn => 'Na času';

  @override
  String get customersClassInvited => 'Pozvan/a';

  @override
  String get customersClassPaused => 'Pauziran';

  @override
  String get customersEmptyMessage =>
      'Dodaj svoje pratioce ili članove teretana u kojima treniraš. Svako koga pozoveš na čas pojaviće se i ovde.';

  @override
  String get customersEmptyTitle => 'Još nema klijenata';

  @override
  String get customersInvite => 'Pozovi';

  @override
  String get customersInviteCancelled => 'Poziv je otkazan';

  @override
  String customersInviteToClasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pozovi na $count časova',
      few: 'Pozovi na $count časa',
      one: 'Pozovi na 1 čas',
      zero: 'Pozovi na časove',
    );
    return '$_temp0';
  }

  @override
  String get customersInvited => 'Poziv je poslat';

  @override
  String get customersJustAdd => 'Samo dodaj';

  @override
  String get customersLogPastSession => 'Unesi prošli trening';

  @override
  String get customersNoActiveClasses =>
      'Još nemaš aktivnih časova na koje možeš da ih pozoveš.';

  @override
  String get customersNoClasses =>
      'Još ne vodiš nijedan čas. Napravi ga na kartici Časovi.';

  @override
  String get customersNoMatches => 'Nijedan klijent ne odgovara pretrazi';

  @override
  String get customersNotFound => 'Ova osoba više nije tvoj klijent.';

  @override
  String get customersNotInClass => 'Nije na ovom času';

  @override
  String get customersProgress => 'Napredak';

  @override
  String get customersProgressLocked => 'Dostupno kada prihvate tvoj poziv';

  @override
  String get customersProgressSubtitle => 'Treninzi, dizanja i mere tela';

  @override
  String get customersRemove => 'Ukloni';

  @override
  String get customersRemoveCustomer => 'Ukloni klijenta';

  @override
  String get customersRemoveCustomerMessage =>
      'Biće uklonjen/a i sa tvojih časova, a predstojeći termini se otkazuju. Više nećeš moći da vidiš njihov napredak.';

  @override
  String customersRemoveCustomerTitle(String name) {
    return 'Ukloniti $name?';
  }

  @override
  String get customersRemoveFromClass => 'Ukloni sa časa';

  @override
  String get customersRemoveFromClassMessage =>
      'Njihovi predstojeći termini ovog časa se otkazuju i dobijaju obaveštenje o tome.';

  @override
  String customersRemoveFromClassTitle(String title) {
    return 'Ukloniti sa časa $title?';
  }

  @override
  String get customersRemoved => 'Klijent je uklonjen';

  @override
  String get customersRemovedFromClass => 'Uklonjen/a sa časa';

  @override
  String get customersSearch => 'Pretraži klijente';

  @override
  String customersSessionWith(String name) {
    return 'Sa: $name';
  }

  @override
  String get customersStartSession => 'Započni trening';

  @override
  String get customersStartSessionSubtitle =>
      'Prati ga uživo; čuva se u njihovim treninzima sa tobom kao trenerom';

  @override
  String get customersStatusAccepted => 'Klijent';

  @override
  String get customersStatusPending => 'Poziv na čekanju';

  @override
  String get customersViewProfile => 'Pogledaj profil';

  @override
  String get customersYourClasses => 'Tvoji časovi';

  @override
  String get draftBadge => 'Nacrt';

  @override
  String get draftChooseSubtitle => 'Nastavi nacrt ili počni ispočetka.';

  @override
  String get draftChooseTitle => 'Tvoji nacrti';

  @override
  String get draftDelete => 'Obriši nacrt';

  @override
  String get draftDeleteTitle => 'Obrisati ovaj nacrt?';

  @override
  String get draftDeleted => 'Nacrt je obrisan';

  @override
  String get draftDiscard => 'Odbaci';

  @override
  String get draftDiscardChanges => 'Odbaci izmene';

  @override
  String draftEdited(String when) {
    return 'Izmenjeno $when';
  }

  @override
  String get draftEditingBanner =>
      'Uređuješ nacrt. Kada ga objaviš, nacrt se briše.';

  @override
  String get draftKeepEditing => 'Nastavi uređivanje';

  @override
  String draftMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotografija i videa',
      few: '$count fotografije i videa',
      one: '1 fotografija ili video',
    );
    return '$_temp0';
  }

  @override
  String draftOpenFailed(String error) {
    return 'Nacrt nije otvoren: $error';
  }

  @override
  String get draftOpening => 'Otvaranje nacrta…';

  @override
  String get draftSave => 'Sačuvaj nacrt';

  @override
  String get draftSaveBody =>
      'Nastavi kasnije tamo gde si stao. Nacrti su privatni — samo ih ti vidiš.';

  @override
  String get draftSaveChanges => 'Sačuvaj izmene';

  @override
  String draftSaveFailed(String error) {
    return 'Nacrt nije sačuvan: $error';
  }

  @override
  String get draftSaveTitle => 'Sačuvati kao nacrt?';

  @override
  String get draftSaved => 'Nacrt je sačuvan';

  @override
  String get draftSaving => 'Čuvanje nacrta…';

  @override
  String get draftStartNew => 'Počni novo';

  @override
  String get draftUntitled => 'Nacrt bez naslova';

  @override
  String get draftUpdateTitle => 'Sačuvati izmene nacrta?';

  @override
  String get feedAddMedia => 'Dodaj fotografije ili video';

  @override
  String get feedAddMore => 'Dodaj';

  @override
  String get feedAllComments => 'Nazad na sve komentare';

  @override
  String get feedCancelReply => 'Otkaži odgovor';

  @override
  String get feedCaptionHint => 'Napiši opis…';

  @override
  String get feedCollapseThread => 'Skupi nit';

  @override
  String get feedCommentsHeader => 'Komentari';

  @override
  String get feedComposerHint => 'Podeli fotografiju ili novost…';

  @override
  String get feedContinueThread => 'Nastavi ovu nit →';

  @override
  String get feedCopied => 'Kopirano';

  @override
  String get feedCopyText => 'Kopiraj tekst';

  @override
  String get feedDeletedComment => '[obrisano]';

  @override
  String get feedDiscard => 'Odbaci';

  @override
  String get feedDiscardTitle => 'Odbaciti ovu objavu?';

  @override
  String get feedDoubleTapToLove => 'Dodirni dvaput za srce';

  @override
  String get feedEmptyExploreBody => 'Popularne javne objave pojaviće se ovde.';

  @override
  String get feedEmptyExploreTitle => 'Još nema ničega za istraživanje';

  @override
  String get feedEmptyHomeBody =>
      'Zaprati ljude ili se učlani u teretanu da bi ovde video njihove objave.';

  @override
  String get feedEmptyHomeTitle => 'Tvoj feed je prazan';

  @override
  String get feedEndOfFeed => 'Video si sve';

  @override
  String get feedExpandThread => 'Proširi nit';

  @override
  String get feedExploreAction => 'Istraži popularne objave';

  @override
  String get feedHiddenComment => '[sakriveno]';

  @override
  String get feedLoadMoreComments => 'Učitaj još komentara';

  @override
  String feedMediaIndex(int index, int count) {
    return '$index/$count';
  }

  @override
  String feedMediaLimit(int count) {
    return 'Najviše $count fotografija ili video snimaka po objavi';
  }

  @override
  String get feedMore => 'još';

  @override
  String get feedMoveLeft => 'Pomeri levo';

  @override
  String get feedMoveRight => 'Pomeri desno';

  @override
  String get feedMultipleMedia => 'Više fotografija ili video snimaka';

  @override
  String get feedNewPost => 'Nova objava';

  @override
  String get feedNoReactions => 'Još nema reakcija';

  @override
  String get feedOp => 'AUTOR';

  @override
  String feedOpenProfile(String name) {
    return 'Otvori profil: $name';
  }

  @override
  String get feedOriginalPoster => 'Autor objave';

  @override
  String get feedPostEmpty => 'Prvo dodaj fotografiju, video ili opis';

  @override
  String get feedPostNotFound => 'Ova objava više nije dostupna.';

  @override
  String get feedPostOptions => 'Opcije objave';

  @override
  String get feedPostTitle => 'Objava';

  @override
  String get feedPostUpdated => 'Objava je izmenjena';

  @override
  String get feedPosted => 'Objavljeno';

  @override
  String feedPostedBy(String name) {
    return 'objavio/la $name';
  }

  @override
  String get feedPrivateAccountNote =>
      'Tvoj nalog je privatan, pa će ovu objavu videti samo tvoji pratioci.';

  @override
  String get feedPublishing => 'Objavljivanje…';

  @override
  String feedReactionsAll(int count) {
    return 'Sve $count';
  }

  @override
  String get feedReactionsTitle => 'Reakcije';

  @override
  String get feedRemoveMedia => 'Ukloni';

  @override
  String get feedReorderHint => 'Zadrži i prevuci da promeniš redosled';

  @override
  String get feedReply => 'Odgovori';

  @override
  String feedReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odgovora',
      few: '$count odgovora',
      one: '1 odgovor',
    );
    return '$_temp0';
  }

  @override
  String feedReplyingTo(String name) {
    return 'Odgovaraš korisniku $name';
  }

  @override
  String get feedSending => 'Šalje se…';

  @override
  String get feedShowLess => 'Prikaži manje';

  @override
  String feedShowMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prikaži još $count odgovora',
      few: 'Prikaži još $count odgovora',
      one: 'Prikaži još 1 odgovor',
    );
    return '$_temp0';
  }

  @override
  String get feedShowParent => 'Prikaži nadređeni komentar';

  @override
  String get feedSortLabel => 'Sortiraj komentare';

  @override
  String get feedSortNew => 'Najnovije';

  @override
  String get feedSortOld => 'Najstarije';

  @override
  String get feedSortTop => 'Najbolje';

  @override
  String get feedTabExplore => 'Istraži';

  @override
  String get feedTabHome => 'Početna';

  @override
  String get feedThreadTitle => 'Nit';

  @override
  String feedUploadingProgress(int index, int count) {
    return 'Otpremanje $index od $count…';
  }

  @override
  String get feedVideo => 'Video';

  @override
  String get feedVisibilityFollowers => 'Pratioci';

  @override
  String get feedVisibilityFollowersHint =>
      'Samo tvoji pratioci mogu da vide ovu objavu';

  @override
  String get feedVisibilityLabel => 'Ko može da vidi';

  @override
  String get feedVisibilityPublic => 'Javno';

  @override
  String get feedVisibilityPublicHint => 'Svi mogu da vide ovu objavu';

  @override
  String get feedWriteReplyHint => 'Napiši odgovor…';

  @override
  String gymBoardCardNoRank(String gym) {
    return 'Pogledaj ko vodi u $gym';
  }

  @override
  String gymBoardCardRank(int rank, int total, String gym) {
    return '#$rank od $total u $gym';
  }

  @override
  String gymBoardCheckInsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dolazaka',
      few: '$count dolaska',
      one: '1 dolazak',
    );
    return '$_temp0';
  }

  @override
  String get gymBoardEmpty => 'Još nikog nema. Budi prvi!';

  @override
  String gymBoardGapCheckIns(int count, int rank) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dolazaka',
      few: '$count dolaska',
      one: '1 dolazak',
    );
    return 'Još $_temp0 do mesta #$rank';
  }

  @override
  String gymBoardGapWorkouts(int count, int rank) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '1 trening',
    );
    return 'Još $_temp0 do mesta #$rank';
  }

  @override
  String get gymBoardInfoHide =>
      'Ne želiš da se pojavljuješ? Isključi \"Prikaži me na tablama teretana\" u Podešavanjima.';

  @override
  String get gymBoardInfoMembers =>
      'Ovde se pojavljuju samo aktivni članovi teretane, a vide je samo članovi i tim teretane.';

  @override
  String get gymBoardInfoPeriod =>
      'Treninzi i Dolasci broje poslednjih 30 dana.';

  @override
  String get gymBoardInfoStreak =>
      'Niz rangira koliko treninga zaredom trenutno imaš. Preskočen planirani trening ili nedostignut nedeljni cilj prekida niz, osim ako ga zamrzavanje ne pokrije.';

  @override
  String get gymBoardInfoTitle => 'Kako rade table teretane';

  @override
  String get gymBoardInfoTooltip => 'Kako table rade';

  @override
  String get gymBoardLoadFailed => 'Tabla nije učitana.';

  @override
  String gymBoardNotMember(String gym) {
    return 'Table teretane su za članove teretane $gym.';
  }

  @override
  String get gymBoardNotOnCheckIns =>
      'Prijavi dolazak u teretanu da bi ušao na ovu tablu.';

  @override
  String get gymBoardNotOnStreak =>
      'Završi trening, započni niz i uđi na tablu.';

  @override
  String get gymBoardNotOnWorkouts => 'Upiši trening da bi ušao na ovu tablu.';

  @override
  String get gymBoardPeriodLast30 => 'Poslednjih 30 dana';

  @override
  String get gymBoardPeriodStreak => 'Treninga zaredom, trenutno';

  @override
  String get gymBoardTabCheckIns => 'Dolasci';

  @override
  String get gymBoardTabStreak => 'Niz';

  @override
  String get gymBoardTabWorkouts => 'Treninzi';

  @override
  String get gymBoardTiedAhead =>
      'Izjednačen si sa onima ispred. Još jedan i penješ se!';

  @override
  String get gymBoardTitle => 'Tabla teretane';

  @override
  String gymBoardWorkoutsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '1 trening',
    );
    return '$_temp0';
  }

  @override
  String get gymBoardYou => 'Ti';

  @override
  String get gymBoardYouLead => 'Ti si na vrhu. Odbrani mesto!';

  @override
  String gymBoardYourRank(int rank) {
    return 'Ti si #$rank';
  }

  @override
  String get mediaAdjustBrightness => 'Osvetljenost';

  @override
  String get mediaAdjustContrast => 'Kontrast';

  @override
  String get mediaAdjustFade => 'Izbledelost';

  @override
  String get mediaAdjustSaturation => 'Zasićenost';

  @override
  String get mediaAdjustTint => 'Nijansa';

  @override
  String get mediaAdjustVignette => 'Vinjeta';

  @override
  String get mediaAdjustWarmth => 'Toplina';

  @override
  String get mediaBackToTools => 'Nazad na alate';

  @override
  String mediaBatchNote(int count) {
    return 'Filteri i podešavanja ovde važe za svih $count stavki i zamenjuju njihove sopstvene. Video snimci se skraćuju pojedinačno.';
  }

  @override
  String get mediaCantEdit => 'Ovaj fajl ne može da se menja.';

  @override
  String get mediaDone => 'Gotovo';

  @override
  String get mediaEdit => 'Izmeni';

  @override
  String get mediaEditAll => 'Izmeni sve';

  @override
  String mediaEditAllTitle(int count) {
    return 'Izmeni sve ($count)';
  }

  @override
  String get mediaEditFailed =>
      'Izmene nisu primenjene. Pokušaj ponovo ili ih resetuj.';

  @override
  String mediaEditItem(int index) {
    return 'Izmeni stavku $index';
  }

  @override
  String get mediaEditTitle => 'Izmeni';

  @override
  String get mediaEdited => 'Izmenjeno';

  @override
  String get mediaFilterArctic => 'Arktik';

  @override
  String get mediaFilterDramatic => 'Dramatično';

  @override
  String get mediaFilterGolden => 'Zlatno';

  @override
  String get mediaFilterMatte => 'Mat';

  @override
  String get mediaFilterMono => 'Mono';

  @override
  String get mediaFilterNoir => 'Noar';

  @override
  String get mediaFilterNormal => 'Normalno';

  @override
  String get mediaFilterPunch => 'Snažno';

  @override
  String get mediaFilterRose => 'Roze';

  @override
  String get mediaFilterSepia => 'Sepija';

  @override
  String get mediaFilterStrength => 'Jačina';

  @override
  String get mediaFilterVintage => 'Vintidž';

  @override
  String get mediaFilterVivid => 'Živo';

  @override
  String get mediaHoldToCompare => 'Pritisni i drži da vidiš original';

  @override
  String get mediaOriginal => 'Original';

  @override
  String mediaProcessing(int index, int count) {
    return 'Primena izmena $index od $count…';
  }

  @override
  String get mediaReset => 'Resetuj';

  @override
  String get mediaResetAll => 'Resetuj sve izmene';

  @override
  String get mediaTabAdjust => 'Podešavanja';

  @override
  String get mediaTabFilter => 'Filter';

  @override
  String get mediaTabTrim => 'Skrati';

  @override
  String get mediaTrimEnd => 'Kraj isečka';

  @override
  String get mediaTrimPickVideo => 'Izaberi video za skraćivanje';

  @override
  String get mediaTrimStart => 'Početak isečka';

  @override
  String mediaTrimSummary(String start, String end, String length) {
    return '$start – $end · $length';
  }

  @override
  String get mediaTrimWindow => 'Isečak, prevuci da ga pomeriš';

  @override
  String get mediaUndo => 'Poništi';

  @override
  String mediaVideoNumber(int index) {
    return 'Video $index';
  }

  @override
  String get nativeHealthApple => 'Apple Health';

  @override
  String nativeHealthBpm(int bpm) {
    return '$bpm otk/min';
  }

  @override
  String nativeHealthConnect(String platform) {
    return 'Poveži $platform';
  }

  @override
  String get nativeHealthConnectSubtitle =>
      'Uvezi merenja težine, vidi korake, san, puls i kalorije sa sata i čuvaj tamo treninge i vodu.';

  @override
  String nativeHealthConnectedTo(String platform) {
    return 'Povezano sa $platform';
  }

  @override
  String nativeHealthDenied(String platform) {
    return 'Pristup za $platform nije odobren.';
  }

  @override
  String get nativeHealthDisconnect => 'Prekini vezu';

  @override
  String nativeHealthDisconnected(String platform) {
    return 'Veza sa $platform je prekinuta.';
  }

  @override
  String get nativeHealthDisconnectedIos =>
      'Veza je prekinuta. Da potpuno ukloniš pristup, otvori aplikaciju Zdravlje → svoj profil → Aplikacije → Gym Bro.';

  @override
  String nativeHealthFailed(String error) {
    return 'Povezivanje nije uspelo: $error';
  }

  @override
  String get nativeHealthGoogle => 'Health Connect';

  @override
  String get nativeHealthHrv => 'HRV';

  @override
  String get nativeHealthImportWeight => 'Uvoz merenja težine';

  @override
  String get nativeHealthImportWeightSubtitle =>
      'Nova iz poslednjih 30 dana, najviše jedno dnevno, samo za dane bez merenja.';

  @override
  String nativeHealthImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uvezeno $count merenja',
      few: 'Uvezena $count merenja',
      one: 'Uvezeno $count merenje',
      zero: 'Nema novih merenja',
    );
    return '$_temp0';
  }

  @override
  String get nativeHealthInstall => 'Instaliraj';

  @override
  String nativeHealthKcal(int kcal) {
    return '$kcal kcal';
  }

  @override
  String nativeHealthLastChecked(String when) {
    return 'Merenja poslednji put proverena $when';
  }

  @override
  String get nativeHealthLatest => 'poslednje';

  @override
  String nativeHealthMs(int ms) {
    return '$ms ms';
  }

  @override
  String get nativeHealthNeverChecked => 'Merenja još nisu proverena';

  @override
  String get nativeHealthNewAccess => 'Dozvoli puls i kalorije';

  @override
  String nativeHealthNewAccessSubtitle(String platform) {
    return '$platform sada može da deli i puls, aktivne kalorije, puls u mirovanju i HRV.';
  }

  @override
  String get nativeHealthNoData => 'Nema podataka';

  @override
  String get nativeHealthNotInstalled =>
      'Health Connect nije instaliran ili ga treba ažurirati.';

  @override
  String get nativeHealthOnThisDevice => 'Samo na ovom uređaju';

  @override
  String nativeHealthRecoverySemantics(String heartRate, String hrv) {
    return 'puls u mirovanju $heartRate, varijabilnost pulsa $hrv';
  }

  @override
  String get nativeHealthRestingHeartRate => 'Puls u mirovanju';

  @override
  String get nativeHealthSection => 'Zdravlje';

  @override
  String get nativeHealthShowActivity => 'Aktivnost na početnom ekranu';

  @override
  String get nativeHealthShowActivitySubtitle =>
      'Današnji koraci, sinoćnji san, puls u mirovanju i HRV na pregledu dana.';

  @override
  String get nativeHealthShowWorkoutStats => 'Puls i kalorije na treninzima';

  @override
  String get nativeHealthShowWorkoutStatsSubtitle =>
      'Prosečan i najviši puls i aktivne kalorije koje je sat zabeležio tokom svakog završenog treninga.';

  @override
  String get nativeHealthSleep => 'San';

  @override
  String nativeHealthSleepDuration(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get nativeHealthSleepLastNight => 'sinoć';

  @override
  String get nativeHealthSteps => 'Koraci';

  @override
  String get nativeHealthStepsToday => 'danas';

  @override
  String get nativeHealthSyncNow => 'Sinhronizuj';

  @override
  String nativeHealthTodaySemantics(String steps, String sleep) {
    return '$steps koraka danas, $sleep sna sinoć';
  }

  @override
  String nativeHealthWeighInNote(String platform) {
    return 'Iz aplikacije $platform';
  }

  @override
  String get nativeHealthWorkoutCalories => 'Aktivne kalorije';

  @override
  String get nativeHealthWorkoutHeartRate => 'Puls';

  @override
  String nativeHealthWorkoutHeartRateValue(int avg, int max) {
    return 'prosečno $avg · najviše $max otk/min';
  }

  @override
  String nativeHealthWorkoutSource(String platform) {
    return 'Puls i kalorije iz aplikacije $platform';
  }

  @override
  String get nativeHealthWriteWater => 'Čuvaj vodu';

  @override
  String get nativeHealthWriteWaterSubtitle => 'Svako uneto piće se čuva.';

  @override
  String get nativeHealthWriteWorkouts => 'Čuvaj treninge';

  @override
  String get nativeHealthWriteWorkoutsSubtitle =>
      'Završeni treninzi se čuvaju kao trening snage.';

  @override
  String get nativeRestAdd30 => '+30 s';

  @override
  String get nativeRestBody => 'Odmor između serija';

  @override
  String get nativeRestChannel => 'Tajmer odmora';

  @override
  String get nativeRestChannelDescription =>
      'Odbrojavanje između serija tokom treninga.';

  @override
  String nativeRestNext(String name) {
    return 'Sledeće: $name';
  }

  @override
  String get nativeRestOverBody => 'Vreme je za sledeću seriju';

  @override
  String get nativeRestOverTitle => 'Odmor je gotov';

  @override
  String get nativeRestSkip => 'Preskoči';

  @override
  String get nativeRestTitle => 'Odmor';

  @override
  String get nativeWidgetOpenApp => 'Otvori Gym Bro da osvežiš';

  @override
  String get nativeWidgetSignedOut => 'Prijavi se u Gym Bro';

  @override
  String get nativeWidgetStreak => 'Niz';

  @override
  String get nativeWidgetToday => 'Danas';

  @override
  String get nutritionAdd => 'Dodaj';

  @override
  String get nutritionAddFoodItem => 'Dodaj namirnicu';

  @override
  String get nutritionAddFoodTitle => 'Dodaj hranu';

  @override
  String get nutritionAddImage => 'Dodaj sliku';

  @override
  String get nutritionAddIngredient => 'Dodaj sastojak';

  @override
  String get nutritionAddMineral => 'Dodaj mineral';

  @override
  String nutritionAddNamed(String name) {
    return 'Dodaj: $name';
  }

  @override
  String get nutritionAddPhoto => 'Dodaj fotografiju';

  @override
  String get nutritionAddRecipe => 'Dodaj recept';

  @override
  String get nutritionAddSlot => 'Dodaj obrok';

  @override
  String get nutritionAddStep => 'Dodaj korak';

  @override
  String nutritionAddToSlot(String slot) {
    return 'Dodaj u: $slot';
  }

  @override
  String get nutritionAddVideo => 'Dodaj video';

  @override
  String get nutritionAddVitamin => 'Dodaj vitamin';

  @override
  String get nutritionAllMineralsAdded => 'Svi minerali su već dodati';

  @override
  String get nutritionAllSlotsAdded => 'Svi obroci su već dodati';

  @override
  String get nutritionAllVitaminsAdded => 'Svi vitamini su već dodati';

  @override
  String get nutritionAmount => 'Količina';

  @override
  String get nutritionAssign => 'Dodeli';

  @override
  String get nutritionAssignMealPlanTitle => 'Dodeli plan ishrane';

  @override
  String nutritionAssignPlanToQuestion(String plan, String name) {
    return 'Dodeliti „$plan” korisniku: $name?';
  }

  @override
  String nutritionAssignPlanToSelfQuestion(String plan) {
    return 'Dodeliti „$plan” sebi?';
  }

  @override
  String get nutritionAssignTo => 'Dodeli';

  @override
  String nutritionAssignedBy(String name) {
    return 'Dodela od: $name';
  }

  @override
  String get nutritionAssignedByMe => 'Koje dodeljujem';

  @override
  String nutritionAssignedOn(String date) {
    return 'Dodeljeno $date';
  }

  @override
  String get nutritionAssignedToMe => 'Dodeljeni meni';

  @override
  String nutritionAssignmentFor(String name) {
    return 'Za: $name';
  }

  @override
  String nutritionBarcodeExample(String example) {
    return 'npr. $example';
  }

  @override
  String nutritionBarcodeNotFound(String code) {
    return 'Nije pronađen proizvod za bar-kod $code';
  }

  @override
  String get nutritionBarcodeOptional => 'Bar-kod (opciono)';

  @override
  String nutritionBarcodeValue(String code) {
    return 'Bar-kod $code';
  }

  @override
  String get nutritionBasicInfo => 'Osnovni podaci';

  @override
  String get nutritionBrandOptional => 'Brend (opciono)';

  @override
  String get nutritionCalories => 'Kalorije';

  @override
  String get nutritionCameraAccessOff => 'Pristup kameri je isključen';

  @override
  String get nutritionCameraAccessOffHint =>
      'Dozvoli Gym Bro aplikaciji pristup kameri u podešavanjima uređaja da bi skenirao bar-kodove ili ručno unesi kod.';

  @override
  String get nutritionCameraUnavailable => 'Kamera nije dostupna';

  @override
  String get nutritionCameraUnavailableHint =>
      'Kamera nije mogla da se pokrene. Možeš ručno da uneseš broj bar-koda.';

  @override
  String get nutritionCancelEditing => 'Otkaži izmenu';

  @override
  String get nutritionCannotBeUndone => 'Ovo ne može da se poništi.';

  @override
  String get nutritionCarbs => 'Ugljeni hidrati';

  @override
  String get nutritionCarbsLetter => 'U';

  @override
  String get nutritionCarbsShort => 'UH';

  @override
  String nutritionChooseDailyPlanFor(String week, String day) {
    return 'Izaberi dnevni plan za $week, $day';
  }

  @override
  String get nutritionClearSearch => 'Obriši pretragu';

  @override
  String get nutritionClearStartDate => 'Obriši datum početka';

  @override
  String get nutritionClearUnassign => 'Obriši / ukloni dodelu';

  @override
  String get nutritionComment => 'Komentariši';

  @override
  String nutritionCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentara',
      few: '$count komentara',
      one: '$count komentar',
    );
    return '$_temp0';
  }

  @override
  String get nutritionCommentOptions => 'Opcije komentara';

  @override
  String get nutritionComments => 'Komentari';

  @override
  String nutritionCommentsWithCount(int count) {
    return 'Komentari ($count)';
  }

  @override
  String nutritionCommunityTitle(String business) {
    return '$business · Zajednica';
  }

  @override
  String get nutritionComputedPerServing => 'Izračunato po porciji';

  @override
  String get nutritionCookMinLabel => 'Kuvanje (min)';

  @override
  String get nutritionCreate => 'Napravi';

  @override
  String get nutritionCreateItem => 'Napravi namirnicu';

  @override
  String nutritionDailyAveragePlannedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dnevni prosek · $count planiranih dana',
      few: 'Dnevni prosek · $count planirana dana',
      one: 'Dnevni prosek · $count planiran dan',
    );
    return '$_temp0';
  }

  @override
  String nutritionDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      few: '$count dana',
      one: '$count dan',
    );
    return 'pre $_temp0';
  }

  @override
  String nutritionDaysPlannedOfSeven(int count) {
    return 'Planirano $count od 7 dana';
  }

  @override
  String get nutritionDeleteCommentTitle => 'Obrisati komentar?';

  @override
  String get nutritionDeleteFoodItemTitle => 'Obrisati namirnicu?';

  @override
  String nutritionDeleteMealPlanMessage(String name) {
    return 'Trajno ukloniti „$name”? Sve dodele ovog plana takođe će biti uklonjene.';
  }

  @override
  String get nutritionDeleteMealPlanTitle => 'Obrisati plan ishrane?';

  @override
  String get nutritionDeletePost => 'Obriši objavu';

  @override
  String get nutritionDeletePostTitle => 'Obrisati objavu?';

  @override
  String get nutritionDeleteRecipeTitle => 'Obrisati recept?';

  @override
  String get nutritionDeletedUser => 'Obrisan korisnik';

  @override
  String get nutritionDescription => 'Opis';

  @override
  String get nutritionDragToReorder => 'Prevuci za promenu redosleda';

  @override
  String get nutritionDrinkBeer => 'Pivo';

  @override
  String get nutritionDrinkBlackTea => 'Crni čaj';

  @override
  String get nutritionDrinkCider => 'Sajder';

  @override
  String get nutritionDrinkCocktail => 'Koktel';

  @override
  String get nutritionDrinkCoffee => 'Kafa';

  @override
  String get nutritionDrinkDairyMilk => 'Mleko';

  @override
  String get nutritionDrinkEnergy => 'Energetsko piće';

  @override
  String get nutritionDrinkEspresso => 'Espreso';

  @override
  String get nutritionDrinkFlavouredWater => 'Aromatizovana voda';

  @override
  String get nutritionDrinkFruitJuice => 'Voćni sok';

  @override
  String get nutritionDrinkGreenTea => 'Zeleni čaj';

  @override
  String get nutritionDrinkHerbalTea => 'Biljni čaj';

  @override
  String get nutritionDrinkIsotonic => 'Izotonik';

  @override
  String get nutritionDrinkKefir => 'Kefir';

  @override
  String get nutritionDrinkKombucha => 'Kombuha';

  @override
  String get nutritionDrinkMealReplacement => 'Zamena za obrok';

  @override
  String get nutritionDrinkPlantMilk => 'Biljno mleko';

  @override
  String get nutritionDrinkProteinShake => 'Proteinski šejk';

  @override
  String get nutritionDrinkShake => 'Šejk';

  @override
  String get nutritionDrinkSmoothie => 'Smuti';

  @override
  String get nutritionDrinkSoda => 'Gazirani sok';

  @override
  String get nutritionDrinkSparklingWater => 'Gazirana voda';

  @override
  String get nutritionDrinkSpirit => 'Žestoko piće';

  @override
  String get nutritionDrinkSports => 'Sportski napitak';

  @override
  String get nutritionDrinkStillWater => 'Negazirana voda';

  @override
  String get nutritionDrinkVegetableJuice => 'Sok od povrća';

  @override
  String get nutritionDrinkWine => 'Vino';

  @override
  String get nutritionDuration => 'Trajanje';

  @override
  String get nutritionEditAmountOrMeal => 'Izmeni količinu ili obrok';

  @override
  String get nutritionEditDailyPlanTitle => 'Izmeni dnevni plan';

  @override
  String get nutritionEditFoodItemTitle => 'Izmeni namirnicu';

  @override
  String get nutritionEditMealPlanTitle => 'Izmeni plan ishrane';

  @override
  String get nutritionEditMicronutrients => 'Izmeni mikronutrijente';

  @override
  String get nutritionEditPost => 'Izmeni objavu';

  @override
  String get nutritionEditPostTitle => 'Izmeni objavu';

  @override
  String get nutritionEditRecipeTitle => 'Izmeni recept';

  @override
  String get nutritionEdited => 'Izmenjeno';

  @override
  String get nutritionEditedLower => 'izmenjeno';

  @override
  String get nutritionEditingComment => 'Izmena komentara';

  @override
  String nutritionEndsOn(String date) {
    return 'Završava se $date';
  }

  @override
  String get nutritionEnterBarcode => 'Unesi bar-kod';

  @override
  String get nutritionEnterCodeManually => 'Unesi kod ručno';

  @override
  String get nutritionEnterPositiveNumber => 'Unesi pozitivan broj';

  @override
  String get nutritionEnterValidNumber => 'Unesi ispravan broj';

  @override
  String get nutritionFat => 'Masti';

  @override
  String get nutritionFatLetter => 'M';

  @override
  String get nutritionFiber => 'Vlakna';

  @override
  String nutritionFiberNoTargets(int fiber) {
    return 'Vlakna $fiber g · Nema ciljeva iz plana ishrane za ovaj dan';
  }

  @override
  String nutritionFiberWithTargets(int fiber, int target) {
    return 'Vlakna $fiber / $target g · Ciljevi iz tvog plana ishrane';
  }

  @override
  String get nutritionFilterAll => 'Sve';

  @override
  String get nutritionFoodBabyFood => 'Hrana za bebe';

  @override
  String get nutritionFoodBaking => 'Sastojci za pečenje';

  @override
  String get nutritionFoodBeans => 'Pasulj i mahunarke';

  @override
  String get nutritionFoodBeef => 'Govedina';

  @override
  String get nutritionFoodBiscuitCookie => 'Keks';

  @override
  String get nutritionFoodBreadBakery => 'Hleb i peciva';

  @override
  String get nutritionFoodButter => 'Puter';

  @override
  String get nutritionFoodCanned => 'Konzervirana hrana';

  @override
  String get nutritionFoodCerealBar => 'Musli pločica';

  @override
  String get nutritionFoodCheese => 'Sir';

  @override
  String get nutritionFoodChips => 'Čips';

  @override
  String get nutritionFoodChocolateCandy => 'Čokolada i slatkiši';

  @override
  String get nutritionFoodCorn => 'Kukuruz';

  @override
  String get nutritionFoodCream => 'Pavlaka';

  @override
  String get nutritionFoodDiary => 'Dnevnik ishrane';

  @override
  String get nutritionFoodDressing => 'Dresing';

  @override
  String get nutritionFoodEgg => 'Jaja';

  @override
  String get nutritionFoodFish => 'Riba';

  @override
  String get nutritionFoodFrozen => 'Smrznuta hrana';

  @override
  String get nutritionFoodFruit => 'Voće';

  @override
  String get nutritionFoodGameMeat => 'Divljač';

  @override
  String get nutritionFoodGrainCereal => 'Žitarice';

  @override
  String get nutritionFoodHerbFresh => 'Sveže začinsko bilje';

  @override
  String get nutritionFoodJamSpread => 'Džem i namazi';

  @override
  String get nutritionFoodLamb => 'Jagnjetina';

  @override
  String get nutritionFoodLentils => 'Sočivo';

  @override
  String get nutritionFoodMilk => 'Mleko';

  @override
  String get nutritionFoodMushroom => 'Pečurke';

  @override
  String get nutritionFoodNuts => 'Orašasti plodovi';

  @override
  String get nutritionFoodOilFat => 'Ulja i masti';

  @override
  String get nutritionFoodPastaNoodle => 'Testenina';

  @override
  String get nutritionFoodPlantMilk => 'Biljno mleko';

  @override
  String get nutritionFoodPork => 'Svinjetina';

  @override
  String get nutritionFoodPotatoTuber => 'Krompir i krtole';

  @override
  String get nutritionFoodPoultry => 'Piletina i živina';

  @override
  String get nutritionFoodProcessedMeat => 'Mesne prerađevine';

  @override
  String get nutritionFoodReadyMeal => 'Gotovo jelo';

  @override
  String get nutritionFoodRice => 'Pirinač';

  @override
  String get nutritionFoodSauceCondiment => 'Sosevi i dodaci';

  @override
  String get nutritionFoodSeafood => 'Morski plodovi';

  @override
  String get nutritionFoodSeeds => 'Semenke';

  @override
  String get nutritionFoodSnackBar => 'Snek pločica';

  @override
  String get nutritionFoodSupplementPowder => 'Suplement u prahu';

  @override
  String get nutritionFoodSweetener => 'Zaslađivač';

  @override
  String get nutritionFoodVegetable => 'Povrće';

  @override
  String get nutritionFoodYogurt => 'Jogurt';

  @override
  String get nutritionFoods => 'Namirnice';

  @override
  String nutritionHoursAgo(int count) {
    return 'pre $count h';
  }

  @override
  String get nutritionImageUrl => 'URL slike';

  @override
  String get nutritionImages => 'Slike';

  @override
  String nutritionImportedFromOff(String name) {
    return 'Uvezeno „$name” iz Open Food Facts baze. Proveri vrednosti pre nego što se osloniš na njih.';
  }

  @override
  String get nutritionIngredients => 'Sastojci';

  @override
  String get nutritionInstructionHint => 'Uputstvo…';

  @override
  String get nutritionItemFallback => 'Stavka';

  @override
  String get nutritionJustNow => 'Upravo sad';

  @override
  String get nutritionKcal => 'kcal';

  @override
  String nutritionKcalEatenSemantics(int eaten) {
    return 'Unete kalorije: $eaten kcal';
  }

  @override
  String nutritionKcalLeft(int count) {
    return 'još $count';
  }

  @override
  String nutritionKcalOver(int count) {
    return '$count preko';
  }

  @override
  String nutritionKcalPer100(int kcal, String per100) {
    return '$kcal kcal $per100';
  }

  @override
  String nutritionKcalPerServing(int kcal) {
    return '$kcal kcal po porciji';
  }

  @override
  String get nutritionKcalPerServingLabel => 'kcal po porciji';

  @override
  String nutritionKcalRingSemantics(int eaten, int target) {
    return 'Kalorije: $eaten od $target kcal';
  }

  @override
  String nutritionKcalValue(int kcal) {
    return '$kcal kcal';
  }

  @override
  String nutritionLabelWithUnit(String label, String unit) {
    return '$label ($unit)';
  }

  @override
  String get nutritionLike => 'Sviđa mi se';

  @override
  String nutritionLikeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sviđanja',
      few: '$count sviđanja',
      one: '$count sviđanje',
      zero: 'Nema sviđanja',
    );
    return '$_temp0';
  }

  @override
  String get nutritionLoadMore => 'Učitaj još';

  @override
  String get nutritionLogAction => 'Zabeleži';

  @override
  String get nutritionLogAnyway => 'Ipak zabeleži';

  @override
  String get nutritionLogPlannedAllDuplicateWarning =>
      'Neki obroci već imaju unose za danas. Planirane stavke biće dodate pored njih.';

  @override
  String get nutritionLogPlannedMeals => 'Zabeleži planirane obroke';

  @override
  String get nutritionLogPlannedMealsQuestion => 'Zabeležiti planirane obroke?';

  @override
  String nutritionLogPlannedSlotDuplicateWarning(String slot) {
    return '$slot već ima unose. Planirane stavke biće dodate pored njih.';
  }

  @override
  String get nutritionLogToDiary => 'Upiši u dnevnik';

  @override
  String get nutritionLogToToday => 'Zabeleži za danas';

  @override
  String nutritionLoggedItemToSlot(String name, String slot) {
    return '$name dodato u: $slot';
  }

  @override
  String nutritionLoggedPlannedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zabeleženo $count planiranih stavki',
      few: 'Zabeležene $count planirane stavke',
      one: 'Zabeležena $count planirana stavka',
    );
    return '$_temp0';
  }

  @override
  String nutritionLoggedToSlot(String slot) {
    return 'Dodato u: $slot';
  }

  @override
  String get nutritionLookUp => 'Pretraži';

  @override
  String get nutritionLookingUpProduct => 'Tražim proizvod…';

  @override
  String get nutritionMacronutrients => 'Makronutrijenti';

  @override
  String get nutritionMeal => 'Obrok';

  @override
  String nutritionMealCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obroka',
      few: '$count obroka',
      one: '$count obrok',
    );
    return '$_temp0';
  }

  @override
  String get nutritionMealPlanFallback => 'Plan ishrane';

  @override
  String get nutritionMealPlansTitle => 'Planovi ishrane';

  @override
  String get nutritionMealSlots => 'Obroci';

  @override
  String get nutritionMemberFallback => 'člana';

  @override
  String get nutritionMicronutrients => 'Mikronutrijenti';

  @override
  String nutritionMicronutrientsOptionalHint(String per100) {
    return 'Opciono. Količine $per100.';
  }

  @override
  String get nutritionMine => 'Moje';

  @override
  String get nutritionMineral => 'Mineral';

  @override
  String get nutritionMinerals => 'Minerali';

  @override
  String nutritionMinutesAgo(int count) {
    return 'pre $count min';
  }

  @override
  String get nutritionMoveToMeal => 'Premesti u obrok';

  @override
  String get nutritionMyself => 'Sebi';

  @override
  String get nutritionNameRequiredLabel => 'Naziv *';

  @override
  String get nutritionNewDailyPlanMenu => 'Novi dnevni plan';

  @override
  String get nutritionNewDailyPlanTitle => 'Novi dnevni plan';

  @override
  String get nutritionNewFoodItemTitle => 'Nova namirnica';

  @override
  String get nutritionNewMealPlanTitle => 'Novi plan ishrane';

  @override
  String get nutritionNewPost => 'Nova objava';

  @override
  String get nutritionNewRecipeTitle => 'Novi recept';

  @override
  String get nutritionNextDay => 'Sledeći dan';

  @override
  String get nutritionNoAssignmentsByMe =>
      'Nema planova ishrane koje si dodelio drugima';

  @override
  String get nutritionNoAssignmentsToMe =>
      'Još ti nije dodeljen nijedan plan ishrane';

  @override
  String get nutritionNoCommentsYet => 'Još nema komentara';

  @override
  String get nutritionNoDailyPlansFound => 'Nema pronađenih dnevnih planova';

  @override
  String get nutritionNoEntries => 'Nema unosa';

  @override
  String get nutritionNoEntriesYet => 'Još nema unosa';

  @override
  String get nutritionNoFoodItemsFound => 'Nema pronađenih namirnica';

  @override
  String get nutritionNoFoodsFound => 'Nema pronađenih namirnica';

  @override
  String get nutritionNoFoodsFoundHint =>
      'Probaj drugu pretragu ili skeniraj bar-kod proizvoda.';

  @override
  String get nutritionNoIngredientsYet => 'Još nema dodatih sastojaka';

  @override
  String get nutritionNoMealPlansFound => 'Nema pronađenih planova ishrane';

  @override
  String get nutritionNoMealsYet => 'Još nema dodatih obroka';

  @override
  String get nutritionNoMembersMatch => 'Nijedan član ne odgovara pretrazi';

  @override
  String get nutritionNoMembersToCoach =>
      'Nema članova koje treniraš. Ovde se prikazuju članovi teretana u kojima radiš ili treniraš.';

  @override
  String get nutritionNoMicronutrients =>
      'Za ovu namirnicu nisu uneti vitamini ni minerali.';

  @override
  String get nutritionNoMicronutrientsAdded =>
      'Nema dodatih vitamina ni minerala';

  @override
  String get nutritionNoOwnMealPlans => 'Još nemaš nijedan svoj plan ishrane';

  @override
  String get nutritionNoPostsYet => 'Još nema objava';

  @override
  String get nutritionNoRecipesFound => 'Nema pronađenih recepata';

  @override
  String get nutritionNoResults => 'Nema rezultata';

  @override
  String get nutritionNoStepsYet => 'Još nema dodatih koraka';

  @override
  String get nutritionNoteOptional => 'Napomena (opciono)';

  @override
  String get nutritionNothingLogged => 'Ništa nije zabeleženo';

  @override
  String get nutritionNothingLoggedThisDay =>
      'Za ovaj dan nije zabeležena hrana.';

  @override
  String get nutritionNothingPlanned => 'Ništa nije planirano';

  @override
  String get nutritionNutrient => 'Nutrijent';

  @override
  String nutritionNutrientListLoadFailed(String error) {
    return 'Učitavanje liste nutrijenata nije uspelo: $error';
  }

  @override
  String nutritionOfTargetKcal(int target) {
    return 'od $target kcal';
  }

  @override
  String nutritionPcfGrams(int protein, int carbs, int fat) {
    return 'P ${protein}g · U ${carbs}g · M ${fat}g';
  }

  @override
  String nutritionPcfShort(int protein, int carbs, int fat) {
    return 'P $protein · U $carbs · M $fat';
  }

  @override
  String nutritionPer100Unit(String unit) {
    return 'na 100$unit';
  }

  @override
  String get nutritionPerServing => 'po porciji';

  @override
  String nutritionPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotografija',
      few: '$count fotografije',
      one: '$count fotografija',
    );
    return '$_temp0';
  }

  @override
  String nutritionPhotoOf(String name) {
    return 'Fotografija: $name';
  }

  @override
  String get nutritionPickDate => 'Izaberi datum';

  @override
  String nutritionPlanAssignedTo(String plan, String name) {
    return '„$plan” dodeljen korisniku: $name';
  }

  @override
  String nutritionPlanAssignedToSelf(String plan) {
    return '„$plan” je dodeljen tebi';
  }

  @override
  String get nutritionPlanNameRequiredLabel => 'Naziv plana *';

  @override
  String nutritionPlannedSummary(String items, int kcal) {
    return 'Planirano: $items · $kcal kcal';
  }

  @override
  String get nutritionPointCameraAtBarcode =>
      'Usmeri kameru ka bar-kodu proizvoda';

  @override
  String get nutritionPostAction => 'Objavi';

  @override
  String get nutritionPostPhoto => 'Fotografija iz objave';

  @override
  String nutritionPostPhotoOf(int index, int count) {
    return 'Fotografija $index od $count';
  }

  @override
  String get nutritionPrepMinLabel => 'Priprema (min)';

  @override
  String get nutritionPreviousDay => 'Prethodni dan';

  @override
  String get nutritionPrivate => 'Privatno';

  @override
  String get nutritionProductNotFound => 'Proizvod nije pronađen';

  @override
  String nutritionProductNotFoundMessage(String code) {
    return 'Nema podataka za bar-kod $code. Da li želiš sam da napraviš namirnicu?';
  }

  @override
  String get nutritionProtein => 'Proteini';

  @override
  String get nutritionProteinLetter => 'P';

  @override
  String get nutritionPublic => 'Javno';

  @override
  String get nutritionQtyShort => 'Kol.';

  @override
  String get nutritionQuantity => 'Količina';

  @override
  String nutritionRecipeCookTime(int minutes) {
    return 'Kuvanje $minutes min';
  }

  @override
  String get nutritionRecipeFallback => 'Recept';

  @override
  String get nutritionRecipeNameRequiredLabel => 'Naziv recepta *';

  @override
  String nutritionRecipePrepTime(int minutes) {
    return 'Priprema $minutes min';
  }

  @override
  String get nutritionRecipes => 'Recepti';

  @override
  String get nutritionRemove => 'Ukloni';

  @override
  String nutritionRemoveAssignmentMessage(String name) {
    return '„$name” više neće biti dodeljen.';
  }

  @override
  String get nutritionRemoveAssignmentTitle => 'Ukloniti dodelu?';

  @override
  String get nutritionRemoveImage => 'Ukloni sliku';

  @override
  String get nutritionRemoveIngredient => 'Ukloni sastojak';

  @override
  String nutritionRemoveNamed(String name) {
    return 'Ukloni: $name';
  }

  @override
  String nutritionRemovePermanently(String name) {
    return 'Trajno ukloniti „$name”?';
  }

  @override
  String get nutritionRemovePhoto => 'Ukloni fotografiju';

  @override
  String get nutritionRemoveSlot => 'Ukloni obrok';

  @override
  String get nutritionRemoveStep => 'Ukloni korak';

  @override
  String get nutritionRemoveVideo => 'Ukloni video';

  @override
  String nutritionRemovedItem(String name) {
    return 'Uklonjeno: $name';
  }

  @override
  String get nutritionRestFree => 'Odmor / slobodno';

  @override
  String get nutritionSaveComment => 'Sačuvaj komentar';

  @override
  String get nutritionScanBarcode => 'Skeniraj bar-kod';

  @override
  String get nutritionSchedule => 'Raspored';

  @override
  String get nutritionSearchDailyPlansHint => 'Pretraži dnevne planove…';

  @override
  String get nutritionSearchFoodItemsHint => 'Pretraži namirnice…';

  @override
  String get nutritionSearchFoodsAndRecipes => 'Pretraži namirnice i recepte';

  @override
  String get nutritionSearchHint => 'Pretraži…';

  @override
  String get nutritionSearchMealPlansHint => 'Pretraži planove ishrane…';

  @override
  String get nutritionSearchMembersHint => 'Pretraži članove…';

  @override
  String get nutritionSearchRecipesHint => 'Pretraži recepte…';

  @override
  String get nutritionSelectMealSlot => 'Izaberi obrok';

  @override
  String get nutritionSelfAssigned => 'Samostalno dodeljen';

  @override
  String get nutritionSendComment => 'Pošalji komentar';

  @override
  String get nutritionServingUnit => 'Jedinica mere';

  @override
  String get nutritionServings => 'Porcije';

  @override
  String nutritionServingsAmount(num count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$amount porcija',
      few: '$amount porcije',
      one: '$amount porcija',
    );
    return '$_temp0';
  }

  @override
  String get nutritionServingsRequiredLabel => 'Broj porcija *';

  @override
  String get nutritionSetAsThumbnail => 'Postavi kao naslovnu sliku';

  @override
  String get nutritionShareHint => 'Šta želiš da podeliš?';

  @override
  String get nutritionSlotAfternoonSnack => 'Popodnevna užina';

  @override
  String get nutritionSlotBreakfast => 'Doručak';

  @override
  String get nutritionSlotDinner => 'Večera';

  @override
  String get nutritionSlotEveningSnack => 'Večernja užina';

  @override
  String get nutritionSlotLunch => 'Ručak';

  @override
  String get nutritionSlotMorningSnack => 'Jutarnja užina';

  @override
  String get nutritionSlotPostWorkout => 'Posle treninga';

  @override
  String get nutritionSlotPreWorkout => 'Pre treninga';

  @override
  String get nutritionSpiceBlend => 'Mešavina začina';

  @override
  String get nutritionSpiceDriedHerb => 'Sušeno začinsko bilje';

  @override
  String get nutritionSpiceDryMarinade => 'Suva marinada';

  @override
  String get nutritionSpiceExtract => 'Ekstrakt / esencija';

  @override
  String get nutritionSpiceGround => 'Mleveni začin';

  @override
  String get nutritionSpicePepper => 'Biber';

  @override
  String get nutritionSpiceRub => 'Začinska mešavina za meso';

  @override
  String get nutritionSpiceSalt => 'So';

  @override
  String get nutritionSpiceSeed => 'Seme začina';

  @override
  String get nutritionSpiceWhole => 'Začin u zrnu';

  @override
  String get nutritionStartConversation => 'Započni razgovor ispod.';

  @override
  String get nutritionStartDateOptional => 'Datum početka (opciono)';

  @override
  String nutritionStartsOn(String date) {
    return 'Počinje $date';
  }

  @override
  String get nutritionStepImageUrlOptional => 'URL slike za korak (opciono)';

  @override
  String nutritionStepNumber(int number) {
    return 'Korak $number';
  }

  @override
  String nutritionStepPhoto(int number) {
    return 'Fotografija za korak $number';
  }

  @override
  String get nutritionSteps => 'Koraci';

  @override
  String get nutritionSubtypeOther => 'Ostalo';

  @override
  String get nutritionSubtypeRequiredLabel => 'Podtip *';

  @override
  String get nutritionSystem => 'Sistemski';

  @override
  String get nutritionTabAssigned => 'Dodeljeni';

  @override
  String get nutritionTabDailyPlans => 'Dnevni planovi';

  @override
  String get nutritionTabFood => 'Namirnice';

  @override
  String get nutritionTabMyDailyPlans => 'Moji dnevni planovi';

  @override
  String get nutritionTabMyFood => 'Moje namirnice';

  @override
  String get nutritionTabMyLibrary => 'Moja biblioteka';

  @override
  String get nutritionTabMyMealPlans => 'Moji planovi ishrane';

  @override
  String get nutritionTabMyRecipes => 'Moji recepti';

  @override
  String get nutritionTabPlans => 'Planovi';

  @override
  String get nutritionThumbnail => 'Naslovna slika';

  @override
  String get nutritionTitleOptional => 'Naslov (opciono)';

  @override
  String get nutritionTomorrow => 'Sutra';

  @override
  String get nutritionTorchOff => 'Isključi baterijsku lampu';

  @override
  String get nutritionTorchOn => 'Uključi baterijsku lampu';

  @override
  String get nutritionTotals => 'Ukupno';

  @override
  String get nutritionTryAnotherSearch => 'Probaj drugi pojam za pretragu.';

  @override
  String get nutritionType => 'Tip';

  @override
  String get nutritionTypeDrink => 'Piće';

  @override
  String get nutritionTypeFood => 'Hrana';

  @override
  String get nutritionTypeSpice => 'Začin';

  @override
  String get nutritionUnassigned => 'Nije dodeljeno';

  @override
  String get nutritionUnit => 'Jedinica';

  @override
  String get nutritionUnitServings => 'porcije';

  @override
  String get nutritionUnlike => 'Ukloni sviđanje';

  @override
  String get nutritionUploadPhoto => 'Otpremi fotografiju';

  @override
  String nutritionUsersDiary(String name) {
    return 'Dnevnik ishrane: $name';
  }

  @override
  String nutritionValuesPer(String per100) {
    return 'Vrednosti $per100';
  }

  @override
  String nutritionVideoNumber(int number) {
    return 'Video $number';
  }

  @override
  String get nutritionVideoUrl => 'URL videa';

  @override
  String get nutritionVideos => 'Video snimci';

  @override
  String get nutritionVisibleToAllUsers => 'Vidljivo svim korisnicima';

  @override
  String get nutritionVitamin => 'Vitamin';

  @override
  String get nutritionVitamins => 'Vitamini';

  @override
  String nutritionWeekDay(int week, int day) {
    return 'Nedelja $week · Dan $day';
  }

  @override
  String nutritionWeekNumber(int number) {
    return 'Nedelja $number';
  }

  @override
  String nutritionWeeksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nedelja',
      few: '$count nedelje',
      one: '$count nedelja',
    );
    return '$_temp0';
  }

  @override
  String nutritionWeeksShort(int count) {
    return '$count ned.';
  }

  @override
  String get nutritionWriteCommentHint => 'Napiši komentar…';

  @override
  String get nutritionWriteSomethingFirst => 'Prvo nešto napiši';

  @override
  String get nutritionYesterday => 'Juče';

  @override
  String get nutritionYourCoachFallback => 'tvoj trener';

  @override
  String get nutritionYours => 'Tvoj';

  @override
  String get onboardingBack => 'Nazad';

  @override
  String get onboardingBodyBody =>
      'Nije obavezno. Na osnovu ovoga postavljamo cilj za vodu i liniju cilja na grafikonu težine.';

  @override
  String get onboardingBodyTitle => 'O tebi';

  @override
  String get onboardingContinue => 'Nastavi';

  @override
  String get onboardingCurrentWeight => 'Trenutna težina';

  @override
  String get onboardingDaysBody =>
      'Izaberi broj koji možeš da održiš. Doslednost je važnija od intenziteta.';

  @override
  String get onboardingDaysEasy => 'Lagan početak';

  @override
  String get onboardingDaysIntense => 'Ozbiljna posvećenost';

  @override
  String get onboardingDaysSteady => 'Solidna rutina';

  @override
  String get onboardingDaysStreak =>
      'Ispuni ga svake nedelje da bi tvoj niz ostao živ. Planovi se takođe računaju.';

  @override
  String get onboardingDaysTitle => 'Koliko dana nedeljno ćeš trenirati?';

  @override
  String onboardingDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana nedeljno',
      few: '$count dana nedeljno',
      one: '$count dan nedeljno',
    );
    return '$_temp0';
  }

  @override
  String get onboardingDoneBody =>
      'Ovo je tvoje podešavanje. Dodirni bilo šta da promeniš.';

  @override
  String get onboardingDoneTitle => 'Sve je spremno!';

  @override
  String get onboardingFinish => 'Idemo';

  @override
  String get onboardingGoalBody => 'Izaberi ono što ti je sada najvažnije.';

  @override
  String get onboardingGoalBuildMuscle => 'Izgradnja mišića';

  @override
  String get onboardingGoalBuildMuscleHint => 'Dodaj masu i oblik';

  @override
  String get onboardingGoalEndurance => 'Izdržljivost';

  @override
  String get onboardingGoalEnduranceHint => 'Traj duže i oporavljaj se brže';

  @override
  String get onboardingGoalGetStronger => 'Veća snaga';

  @override
  String get onboardingGoalGetStrongerHint => 'Diži više i obaraj rekorde';

  @override
  String get onboardingGoalLoseFat => 'Gubitak masti';

  @override
  String get onboardingGoalLoseFatHint => 'Istanji se i oseti se lakše';

  @override
  String get onboardingGoalStayFit => 'Ostani u formi';

  @override
  String get onboardingGoalStayFitHint => 'Budi zdrav, aktivan i u pokretu';

  @override
  String get onboardingGoalTitle => 'Koji ti je glavni cilj?';

  @override
  String get onboardingGoalWeight => 'Ciljna težina';

  @override
  String get onboardingGoalWeightSuggested =>
      'Predlog za tvoj cilj. Promeni ga ili obriši.';

  @override
  String get onboardingOptional => 'Nije obavezno';

  @override
  String onboardingProgress(int current, int total) {
    return 'Korak $current od $total';
  }

  @override
  String get onboardingRedo => 'Ponovo podesi';

  @override
  String get onboardingRedoSubtitle => 'Cilj, dani treninga, težina i voda';

  @override
  String get onboardingSaveFailed =>
      'Podešavanje nije sačuvano. Pitaćemo te ponovo sledeći put.';

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingStart => 'Kreni';

  @override
  String get onboardingSummaryDays => 'Trening';

  @override
  String get onboardingSummaryGoal => 'Cilj';

  @override
  String onboardingSummaryGoalOnly(String goal) {
    return 'Cilj: $goal';
  }

  @override
  String get onboardingSummaryNotSet => 'Nije podešeno';

  @override
  String get onboardingSummaryWater => 'Voda';

  @override
  String onboardingSummaryWaterAuto(String amount) {
    return '$amount dnevno (automatski)';
  }

  @override
  String onboardingSummaryWaterCustom(String amount) {
    return '$amount dnevno';
  }

  @override
  String get onboardingSummaryWeight => 'Težina';

  @override
  String onboardingSummaryWeightGoal(String current, String goal) {
    return '$current → $goal';
  }

  @override
  String get onboardingUnits => 'Jedinice';

  @override
  String get onboardingWaterAuto =>
      'Automatski: oko 35 ml po kilogramu telesne težine';

  @override
  String get onboardingWaterAutoNoWeight =>
      'Automatski: dobra početna vrednost dok ne uneseš težinu';

  @override
  String get onboardingWaterBody =>
      'Dobra hidratacija čini svaki trening boljim.';

  @override
  String get onboardingWaterCustom => 'Tvoj cilj';

  @override
  String onboardingWaterGlasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'oko $count čaša od 250 ml',
      few: 'oko $count čaše od 250 ml',
      one: 'oko $count čaša od 250 ml',
    );
    return '$_temp0';
  }

  @override
  String get onboardingWaterLess => 'Manje vode';

  @override
  String onboardingWaterLiters(String liters) {
    return '$liters l';
  }

  @override
  String get onboardingWaterMore => 'Više vode';

  @override
  String get onboardingWaterTitle => 'Tvoj dnevni cilj za vodu';

  @override
  String get onboardingWaterUseAuto => 'Automatski';

  @override
  String onboardingWeightInvalid(String min, String max) {
    return 'Unesi težinu između $min i $max';
  }

  @override
  String get onboardingWelcomeBody =>
      'Nekoliko brzih pitanja i tvoji treninzi, niz i ciljevi su spremni. Traje manje od minuta.';

  @override
  String get onboardingWelcomeGoals =>
      'Postavi ciljeve i prati kako ih dostižeš';

  @override
  String get onboardingWelcomeLater =>
      'Sve ovo možeš kasnije da promeniš u Podešavanjima.';

  @override
  String get onboardingWelcomeStreak => 'Gradi niz koji te vraća u teretanu';

  @override
  String get onboardingWelcomeTitle => 'Dobro došao u Gym Bro';

  @override
  String get onboardingWelcomeTrack => 'Beleži svaki trening i lični rekord';

  @override
  String overloadLast(String sets) {
    return 'Prošli put: $sets';
  }

  @override
  String overloadLastReps(String reps) {
    return 'Prošli put: $reps pon.';
  }

  @override
  String get overloadReasonAddRep => 'Ista težina, jedno ponavljanje više';

  @override
  String overloadReasonAddWeight(String increment) {
    return 'Sva ponavljanja prošli put → +$increment';
  }

  @override
  String get overloadReasonBodyweight =>
      'Jedno ponavljanje više nego prošli put';

  @override
  String overloadReasonDeload(int days) {
    return '$days dana pauze → lakše za početak (−10%)';
  }

  @override
  String overloadTry(String weight, int reps) {
    return 'Probaj $weight × $reps';
  }

  @override
  String overloadTryReps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Probaj $count ponavljanja',
      few: 'Probaj $count ponavljanja',
      one: 'Probaj $count ponavljanje',
    );
    return '$_temp0';
  }

  @override
  String get overloadUse => 'Primeni';

  @override
  String get overloadUseHint => 'Upisuje predlog';

  @override
  String get peopleAccept => 'Prihvati';

  @override
  String get peopleAddFriend => 'Dodaj prijatelja';

  @override
  String get peopleBio => 'Biografija';

  @override
  String get peopleBioHint => 'Reci nešto o svom treningu';

  @override
  String get peopleBioLess => 'manje';

  @override
  String get peopleBioMore => 'više';

  @override
  String get peopleBlock => 'Blokiraj';

  @override
  String get peopleBlockBody =>
      'Neće moći da pronađu tvoj profil, vide tvoje objave niti da ti pišu, a ni ti nećeš videti njihove. Praćenja i prijateljstvo između vas se uklanjaju. Neće dobiti obaveštenje.';

  @override
  String peopleBlockTitle(String username) {
    return 'Blokirati @$username?';
  }

  @override
  String peopleBlockedSnack(String username) {
    return '@$username je blokiran/a';
  }

  @override
  String get peopleBlockedStateBody =>
      'Odblokiraj da bi video/la profil i ponovo komunicirao/la.';

  @override
  String get peopleBlockedStateTitle => 'Blokirao/la si ovaj nalog';

  @override
  String get peopleBlockedUsers => 'Blokirani korisnici';

  @override
  String get peopleBlockedUsersEmpty => 'Nisi blokirao/la nikoga.';

  @override
  String get peopleBlockedUsersSubtitle => 'Osobe koje si blokirao/la';

  @override
  String peopleCancelFollowRequestTitle(String username) {
    return 'Otkazati zahtev za praćenje za @$username?';
  }

  @override
  String peopleCancelFriendRequestTitle(String name) {
    return 'Otkazati zahtev za prijateljstvo za $name?';
  }

  @override
  String get peopleCancelRequest => 'Otkaži zahtev';

  @override
  String get peopleCopyUsername => 'Kopiraj korisničko ime';

  @override
  String get peopleDecline => 'Odbij';

  @override
  String get peopleDiscard => 'Odbaci';

  @override
  String get peopleDiscardTitle => 'Odbaciti izmene?';

  @override
  String get peopleDiscoverable => 'Prikaži me u predlozima i u blizini';

  @override
  String get peopleDiscoverableHint =>
      'Ljudi i dalje mogu da te pronađu pretragom po imenu.';

  @override
  String get peopleDismiss => 'Odbaci';

  @override
  String peopleDistanceKm(int km) {
    return '~$km km';
  }

  @override
  String get peopleDistanceUnder1 => '< 1 km';

  @override
  String get peopleEditProfile => 'Izmeni profil';

  @override
  String get peopleEditTitle => 'Izmeni profil';

  @override
  String get peopleFollow => 'Zaprati';

  @override
  String get peopleFollowBack => 'Uzvrati praćenje';

  @override
  String peopleFollowRequestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zahteva za praćenje',
      few: '$count zahteva za praćenje',
      one: '$count zahtev za praćenje',
    );
    return '$_temp0';
  }

  @override
  String get peopleFollowRequestsTab => 'Zahtevi za praćenje';

  @override
  String get peopleFollowers => 'Pratioci';

  @override
  String peopleFollowersLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pratilaca',
      few: 'Pratioca',
      one: 'Pratilac',
    );
    return '$_temp0';
  }

  @override
  String get peopleFollowing => 'Pratiš';

  @override
  String peopleFriendRequestFrom(String name) {
    return '$name ti je poslao/la zahtev za prijateljstvo';
  }

  @override
  String get peopleFriendRequestSent => 'Zahtev poslat';

  @override
  String peopleFriendRequestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zahteva za prijateljstvo',
      few: '$count zahteva za prijateljstvo',
      one: '$count zahtev za prijateljstvo',
    );
    return '$_temp0';
  }

  @override
  String get peopleFriendRequestsTab => 'Zahtevi za prijateljstvo';

  @override
  String get peopleFriends => 'Prijatelji';

  @override
  String peopleFriendsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prijatelja',
      few: 'Prijatelja',
      one: 'Prijatelj',
    );
    return '$_temp0';
  }

  @override
  String get peopleGoPublicBody =>
      'Svako će moći da vidi tvoje objave i liste pratilaca, a svi zahtevi za praćenje na čekanju biće prihvaćeni.';

  @override
  String get peopleGoPublicConfirm => 'Prebaci na javni';

  @override
  String get peopleGoPublicTitle => 'Prebaciti na javni nalog?';

  @override
  String get peopleInterestBodybuilding => 'Bodibilding';

  @override
  String get peopleInterestBoxing => 'Boks';

  @override
  String get peopleInterestCalisthenics => 'Kalistenika';

  @override
  String get peopleInterestClimbing => 'Penjanje';

  @override
  String get peopleInterestCrossfit => 'CrossFit';

  @override
  String get peopleInterestCycling => 'Biciklizam';

  @override
  String get peopleInterestHiit => 'HIIT';

  @override
  String get peopleInterestHiking => 'Planinarenje';

  @override
  String get peopleInterestMealPrep => 'Priprema obroka';

  @override
  String get peopleInterestMobility => 'Mobilnost';

  @override
  String get peopleInterestNutrition => 'Ishrana';

  @override
  String get peopleInterestOlympicLifting => 'Olimpijsko dizanje';

  @override
  String get peopleInterestPilates => 'Pilates';

  @override
  String get peopleInterestPowerlifting => 'Powerlifting';

  @override
  String peopleInterestRemove(String interest) {
    return 'Ukloni $interest';
  }

  @override
  String get peopleInterestRunning => 'Trčanje';

  @override
  String get peopleInterestStrongman => 'Strongman';

  @override
  String get peopleInterestSwimming => 'Plivanje';

  @override
  String get peopleInterestYoga => 'Joga';

  @override
  String get peopleInterests => 'Interesovanja';

  @override
  String get peopleInterestsHint => 'Dodaj interesovanje';

  @override
  String peopleInterestsMax(int max) {
    return 'Najviše $max interesovanja';
  }

  @override
  String get peopleKeep => 'Zadrži';

  @override
  String get peopleListEmptyFollowers => 'Još nema pratilaca';

  @override
  String get peopleListEmptyFollowing => 'Još ne prati nikoga';

  @override
  String get peopleListEmptyFriends => 'Još nema prijatelja';

  @override
  String get peopleListEmptyMutual => 'Nema zajedničkih prijatelja';

  @override
  String get peopleLocationDenied =>
      'Dozvola za lokaciju je isključena. Možeš je uključiti u podešavanjima telefona.';

  @override
  String get peopleLocationFailed =>
      'Nije moguće odrediti lokaciju. Pokušaj ponovo.';

  @override
  String get peopleLocationOff => 'Ne deliš lokaciju';

  @override
  String get peopleLocationOn => 'Deliš približnu lokaciju (oko 1 km)';

  @override
  String peopleLocationOnUpdated(String when) {
    return 'Deliš približnu lokaciju · ažurirano $when';
  }

  @override
  String get peopleLocationSection => 'Deljenje lokacije';

  @override
  String get peopleLocationServiceOff =>
      'Uključi lokacijske usluge da bi pronašao/la osobe u blizini.';

  @override
  String get peopleLocationStop => 'Prestani da deliš';

  @override
  String get peopleLocationStopped => 'Deljenje lokacije zaustavljeno';

  @override
  String get peopleLocationUpdate => 'Ažuriraj sada';

  @override
  String get peopleLocationUpdated => 'Lokacija ažurirana';

  @override
  String get peopleLocked => 'Privatno';

  @override
  String get peopleMessage => 'Poruka';

  @override
  String get peopleMessageRequestHint => 'Tvoja poruka će stići kao zahtev';

  @override
  String get peopleMoreOptions => 'Još opcija';

  @override
  String get peopleMoreSuggestions => 'Još predloga';

  @override
  String get peopleMutual => 'Zajednički';

  @override
  String peopleMutualFriendsMore(int count, String a, String b) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prijatelj/ica sa: $a, $b i još $count osoba',
      few: 'Prijatelj/ica sa: $a, $b i još $count osobe',
      one: 'Prijatelj/ica sa: $a, $b i još $count osobom',
    );
    return '$_temp0';
  }

  @override
  String peopleMutualFriendsOne(String a) {
    return 'Prijatelj/ica sa: $a';
  }

  @override
  String peopleMutualFriendsTwo(String a, String b) {
    return 'Prijatelj/ica sa: $a i $b';
  }

  @override
  String peopleNearbyEmpty(int km) {
    return 'Još nema nikoga u krugu od $km km.';
  }

  @override
  String get peopleNearbyPrivacyBody =>
      'Tvoju lokaciju čuvamo zaokruženu na oko 1 km i koristimo je samo za prikaz udaljenosti. Tvoja tačna lokacija se nikome ne prikazuje.';

  @override
  String get peopleNearbyPrivacyTitle => 'Pogledaj ko trenira u tvojoj blizini';

  @override
  String get peopleNearbyTitle => 'U blizini';

  @override
  String get peopleNoFollowRequests => 'Nema zahteva za praćenje';

  @override
  String get peopleNoFollowRequestsHint =>
      'Kada je tvoj nalog privatan, ovde se pojavljuju osobe koje žele da te prate.';

  @override
  String get peopleNoFriendRequests => 'Nema zahteva za prijateljstvo';

  @override
  String peopleNoMatches(String query) {
    return 'Niko ne odgovara pretrazi „$query“';
  }

  @override
  String get peopleNoPosts => 'Još nema objava';

  @override
  String get peopleNoSentRequests => 'Nema poslatih zahteva na čekanju';

  @override
  String get peopleNoSuggestions =>
      'Trenutno nema predloga. Prijavi se u teretani ili dodaj interesovanja na profil za bolje predloge.';

  @override
  String get peopleNonFollowerMessages => 'Poruke od osoba koje te ne prate';

  @override
  String get peopleNonFollowerMessagesOff =>
      'Samo pratioci koje si odobrio/la mogu da ti pišu.';

  @override
  String get peopleNonFollowerMessagesPrivate =>
      'Osobe koje nisi odobrio/la kao pratioce mogu da ti pošalju zahtev za poruku.';

  @override
  String get peopleNonFollowerMessagesPublic =>
      'Osobe koje te ne prate mogu direktno da ti pišu.';

  @override
  String get peoplePosts => 'Objave';

  @override
  String peoplePostsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Objava',
      few: 'Objave',
      one: 'Objava',
    );
    return '$_temp0';
  }

  @override
  String get peoplePrivacy => 'Privatnost';

  @override
  String get peoplePrivacySubtitle =>
      'Privatni nalog, poruke, status aktivnosti';

  @override
  String get peoplePrivateAccount => 'Privatni nalog';

  @override
  String get peoplePrivateAccountHint =>
      'Samo osobe koje odobriš vide tvoje fotografije, snimke i liste pratilaca. Svako i dalje može da te pronađe i vidi tvoje komentare i reakcije.';

  @override
  String get peoplePrivateBody =>
      'Zaprati da bi video/la fotografije i snimke.';

  @override
  String get peoplePrivateRequestedBody =>
      'Zahtev za praćenje čeka odobrenje. Videćeš fotografije i snimke kada ga prihvate.';

  @override
  String get peoplePrivateTitle => 'Ovaj nalog je privatan';

  @override
  String get peopleProfileUnavailable => 'Ovaj profil nije dostupan.';

  @override
  String peopleRadiusKm(int km) {
    return '$km km';
  }

  @override
  String get peopleReasonFollowsYou => 'Prati te';

  @override
  String peopleReasonInterests(String interests) {
    return 'Takođe voli: $interests';
  }

  @override
  String peopleReasonMutual(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zajedničkih prijatelja',
      few: '$count zajednička prijatelja',
      one: '$count zajednički prijatelj',
    );
    return '$_temp0';
  }

  @override
  String peopleReasonNearby(int km) {
    return '~$km km udaljenosti';
  }

  @override
  String get peopleReasonNearbyUnder1 => 'Manje od 1 km';

  @override
  String peopleReasonSameClass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zajedničkih časova',
      few: '$count zajednička časa',
      one: 'Zajednički čas',
    );
    return '$_temp0';
  }

  @override
  String peopleReasonSameGym(String gym) {
    return 'Ide u $gym';
  }

  @override
  String get peopleReasonSameTime => 'Trenira u isto vreme';

  @override
  String get peopleRemove => 'Ukloni';

  @override
  String get peopleRemoveFollower => 'Ukloni pratioca';

  @override
  String get peopleRemoveFollowerBody =>
      'Neće dobiti obaveštenje da si ih uklonio/la.';

  @override
  String peopleRemoveFollowerTitle(String username) {
    return 'Ukloniti @$username iz pratilaca?';
  }

  @override
  String get peopleRemoveFriend => 'Ukloni prijatelja';

  @override
  String get peopleRemoveFriendBody =>
      'I dalje ćete pratiti jedno drugo osim ako ne prestaneš da pratiš.';

  @override
  String peopleRemoveFriendTitle(String name) {
    return 'Ukloniti $name iz prijatelja?';
  }

  @override
  String get peopleReport => 'Prijavi';

  @override
  String get peopleReportDetails => 'Detalji (opciono)';

  @override
  String get peopleReportReasonHarassment => 'Uznemiravanje ili maltretiranje';

  @override
  String get peopleReportReasonImpersonation => 'Predstavlja se kao neko drugi';

  @override
  String get peopleReportReasonInappropriate => 'Neprikladan sadržaj';

  @override
  String get peopleReportReasonOther => 'Nešto drugo';

  @override
  String get peopleReportReasonSpam => 'Neželjeni sadržaj';

  @override
  String get peopleReportSend => 'Pošalji prijavu';

  @override
  String get peopleReportSent => 'Hvala. Naš tim će pregledati prijavu.';

  @override
  String peopleReportTitle(String username) {
    return 'Prijavi @$username';
  }

  @override
  String get peopleReportWhy => 'Zašto prijavljuješ ovaj nalog?';

  @override
  String get peopleRequested => 'Zatraženo';

  @override
  String get peopleRequestsSubtitle => 'Zahtevi za praćenje i prijateljstvo';

  @override
  String get peopleRequestsTitle => 'Zahtevi';

  @override
  String get peopleRespond => 'Odgovori';

  @override
  String get peopleSaved => 'Profil sačuvan';

  @override
  String get peopleSearchHint => 'Pretraži po imenu ili korisničkom imenu';

  @override
  String get peopleSearchInList => 'Pretraga';

  @override
  String get peopleSentTab => 'Poslato';

  @override
  String get peopleSettingSaved => 'Sačuvano';

  @override
  String get peopleShare => 'Podeli';

  @override
  String get peopleShareLocation => 'Podeli moju lokaciju';

  @override
  String get peopleShowActivity => 'Prikaži status aktivnosti';

  @override
  String get peopleShowActivityHint =>
      'Osobe sa kojima si povezan/a vide kada si poslednji put bio/la aktivan/na.';

  @override
  String get peopleSuggestionsTitle => 'Osobe koje možda poznaješ';

  @override
  String peopleTrainsAt(String gyms) {
    return 'Trenira u: $gyms';
  }

  @override
  String get peopleUnblock => 'Odblokiraj';

  @override
  String peopleUnblockedSnack(String username) {
    return '@$username je odblokiran/a';
  }

  @override
  String get peopleUnfollow => 'Prestani da pratiš';

  @override
  String get peopleUnfollowPrivateBody =>
      'Ovaj nalog je privatan. Moraćeš ponovo da pošalješ zahtev da bi video/la fotografije i snimke.';

  @override
  String peopleUnfollowTitle(String username) {
    return 'Prestati da pratiš @$username?';
  }

  @override
  String get peopleUsernameCopied => 'Korisničko ime kopirano';

  @override
  String get peopleUsernameInvalid =>
      '3–30 slova, brojeva, tačaka ili donjih crta';

  @override
  String get peopleUsernameTaken => 'To korisničko ime je zauzeto';

  @override
  String get peopleViewProfile => 'Pogledaj profil';

  @override
  String get planAddFood => 'Dodaj hranu';

  @override
  String get planCalendarDone => 'Urađeno';

  @override
  String planCalendarMealSemantics(String title) {
    return 'Obrok: $title';
  }

  @override
  String get planCalendarPlanned => 'Planirano';

  @override
  String get planCalendarSkipped => 'Preskočeno';

  @override
  String planCalendarWorkoutSemantics(String title) {
    return 'Trening: $title';
  }

  @override
  String get planConfirm => 'Potvrdi kako je planirano';

  @override
  String get planConfirmedMeal => 'Obrok upisan kako je planiran';

  @override
  String get planConfirmedWorkout => 'Trening upisan kako je planiran';

  @override
  String get planDeletedMealPlan =>
      'Ovaj plan ishrane je obrisan. Ono što si planirao/la i zabeležio/la ostaje ovde.';

  @override
  String get planDeletedRoutine =>
      'Ova rutina je obrisana. Ono što si planirao/la i zabeležio/la ostaje ovde.';

  @override
  String get planEditDate => 'Datum';

  @override
  String get planEditDuration => 'Trajanje';

  @override
  String get planEditMealTitle => 'Izmeni planirani obrok';

  @override
  String get planEditNote => 'Napomena';

  @override
  String get planEditTime => 'Početak';

  @override
  String get planEditTraining => 'Trening';

  @override
  String get planEditWorkoutTitle => 'Izmeni planirani trening';

  @override
  String get planEditedBadge => 'Izmenjeno';

  @override
  String get planEndedSource =>
      'Ovaj upis je završen. Ono što si planirao/la i zabeležio/la ostaje ovde.';

  @override
  String get planEnrolAssignMember => 'Dodeli članu';

  @override
  String planEnrolAssignedBy(String name) {
    return 'Dodelio: $name';
  }

  @override
  String get planEnrolClearEnd => 'Ukloni datum završetka';

  @override
  String planEnrolDialogTitle(String name) {
    return 'Započni $name';
  }

  @override
  String get planEnrolEndDate => 'Završava se';

  @override
  String get planEnrolLeave => 'Napusti';

  @override
  String get planEnrolLeavePlanBody =>
      'Predstojeći planirani obroci nestaju iz rasporeda. Prošli, i sve što si zabeležio/la, ostaju uz napomenu da si napustio/la plan.';

  @override
  String get planEnrolLeaveRoutineBody =>
      'Predstojeći planirani treninzi nestaju iz rasporeda. Prošli, i sve što si zabeležio/la, ostaju uz napomenu da si napustio/la plan.';

  @override
  String planEnrolLeaveTitle(String name) {
    return 'Napustiti $name?';
  }

  @override
  String planEnrolLeft(String name) {
    return 'Napustio si $name';
  }

  @override
  String get planEnrolManage => 'Podesi';

  @override
  String planEnrolManageTitle(String name) {
    return 'Podesi $name';
  }

  @override
  String get planEnrolMealHint =>
      'Obroci svakog dana idu u tvoj raspored u uobičajeno vreme.';

  @override
  String get planEnrolNoCalendar => 'Bez fiksnih dana, pa nije u rasporedu';

  @override
  String get planEnrolNoEnd => 'Bez datuma završetka';

  @override
  String get planEnrolNote => 'Napomena (opciono)';

  @override
  String get planEnrolOpenSchedule => 'Raspored';

  @override
  String get planEnrolRoutineHint =>
      'Treninzi idu u tvoj raspored u svoje dane, u vreme koje izabereš.';

  @override
  String planEnrolSince(String date) {
    return 'Od $date';
  }

  @override
  String get planEnrolStart => 'Započni';

  @override
  String get planEnrolStartDate => 'Počinje';

  @override
  String get planEnrolStartPlan => 'Započni ovaj plan ishrane';

  @override
  String get planEnrolStartRoutine => 'Započni ovaj program';

  @override
  String planEnrolStarted(String name) {
    return 'Započeo si $name';
  }

  @override
  String planEnrolUntil(String date) {
    return 'do $date';
  }

  @override
  String get planEnrolUpdated => 'Sačuvano';

  @override
  String get planEnrolWildcardHint =>
      'Ovaj program nema fiksne dane, pa se ništa ne dodaje u tvoj raspored — izaberi neki od njegovih treninga kad god vežbaš.';

  @override
  String get planEnrolWorkoutTime => 'Vreme treninga';

  @override
  String planEnrolWorkoutsAt(String time) {
    return 'Treninzi u $time';
  }

  @override
  String get planEnrolledPlan => 'Pratiš ovaj plan ishrane';

  @override
  String get planEnrolledRoutine => 'Pratiš ovaj program';

  @override
  String get planExercises => 'Vežbe';

  @override
  String planLeftMealPlan(String date) {
    return 'Napustio/la si ovaj plan ishrane $date. Ono što si planirao/la i zabeležio/la do tada ostaje ovde.';
  }

  @override
  String planLeftRoutine(String date) {
    return 'Napustio/la si ovu rutinu $date. Ono što si planirao/la i zabeležio/la do tada ostaje ovde.';
  }

  @override
  String get planLinkDayPlan => 'Dnevni plan';

  @override
  String get planLinkMealPlan => 'Plan ishrane';

  @override
  String get planLinkRoutine => 'Rutina';

  @override
  String get planLinkWorkout => 'Trening';

  @override
  String get planLogDifferently => 'Upiši drugačije';

  @override
  String get planLogMeal => 'Upiši obrok';

  @override
  String planLogMealHint(String slot) {
    return '$slot · dodaj namirnicu ili recept';
  }

  @override
  String get planLogWorkout => 'Upiši trening';

  @override
  String get planLogWorkoutHint => 'Vežbe, serije i težine';

  @override
  String get planLoggedItems => 'Upisano';

  @override
  String get planMealFallback => 'Obrok';

  @override
  String planMealItemsKcal(int count, int kcal) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count namirnica',
      few: '$count namirnice',
      one: '1 namirnica',
    );
    return '$_temp0 · $kcal kcal';
  }

  @override
  String get planNoExercises => 'Ovaj trening nema vežbi.';

  @override
  String get planNoItems => 'Za ovaj obrok ništa nije planirano.';

  @override
  String get planOpenDiary => 'Otvori dnevnik ishrane';

  @override
  String get planOpenWorkout => 'Otvori trening';

  @override
  String get planPlannedItems => 'Planirano';

  @override
  String planRemovedMealPlan(String date) {
    return 'Uklonjen/a si sa ovog plana ishrane $date. Ono što si planirao/la i zabeležio/la do tada ostaje ovde.';
  }

  @override
  String planRemovedRoutine(String date) {
    return 'Uklonjen/a si sa ove rutine $date. Ono što si planirao/la i zabeležio/la do tada ostaje ovde.';
  }

  @override
  String get planRestoredSnack => 'Vraćeno u plan';

  @override
  String get planScheduleEmptyDay =>
      'Ništa za ovaj dan. Dodirni sat da upišeš trening ili obrok.';

  @override
  String get planSkip => 'Preskoči';

  @override
  String get planSkippedSnack => 'Preskočeno';

  @override
  String planSlotLabel(String time) {
    return '$time, upiši trening ili obrok';
  }

  @override
  String get planTotal => 'Ukupno';

  @override
  String get planUnskip => 'Vrati u plan';

  @override
  String get planWorkoutFallback => 'Trening';

  @override
  String get polishEmptyChallengesAction => 'Pregledaj izazove';

  @override
  String get polishEmptyChallengesJoinTitle =>
      'Trenutno nema izazova za pridruživanje';

  @override
  String get polishEmptyChallengesTitle => 'Još nema izazova';

  @override
  String get polishEmptyNotificationsBody =>
      'Ovde stižu lajkovi, komentari, praćenja i novosti o časovima.';

  @override
  String get polishEmptyWorkoutsAction => 'Započni prvi trening';

  @override
  String get polishEmptyWorkoutsBody => 'Zabeleži trening i pojaviće se ovde.';

  @override
  String get polishEmptyWorkoutsTitle => 'Još nema treninga';

  @override
  String get polishFeedFindPeople => 'Pronađi ljude za praćenje';

  @override
  String get polishFindPeople => 'Pronađi ljude';

  @override
  String polishFindPeopleRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pronađi ljude, $count zahteva',
      few: 'Pronađi ljude, $count zahteva',
      one: 'Pronađi ljude, $count zahtev',
    );
    return '$_temp0';
  }

  @override
  String get polishSeeAll => 'Prikaži sve';

  @override
  String get polishStartChat => 'Započni razgovor';

  @override
  String get polishTabTrain => 'Trening';

  @override
  String get polishTrainChallengesSubtitle =>
      'Takmiči se sa prijateljima i teretanom';

  @override
  String get polishTrainExercisesSubtitle => 'Biblioteka vežbi sa uputstvima';

  @override
  String get polishTrainHeroBody =>
      'Prati plan treninga ili zabeleži slobodan trening.';

  @override
  String get polishTrainHeroTitle => 'Spreman za trening?';

  @override
  String get polishTrainLast7Days => 'Poslednjih 7 dana';

  @override
  String get polishTrainPlanTrack => 'Planiraj i prati';

  @override
  String get polishTrainProgress => 'Napredak i rekordi';

  @override
  String get polishTrainProgressSubtitle => 'Dizanja, rekordi i mere tela';

  @override
  String get polishTrainRecent => 'Nedavni treninzi';

  @override
  String get polishTrainRoutinesSubtitle => 'Tvoje rutine i planovi';

  @override
  String get polishTrainStatMinutes => 'Minuti';

  @override
  String get polishTrainStatSets => 'Serije';

  @override
  String get polishTrainStatWorkouts => 'Treninzi';

  @override
  String get postShareAction => 'Podeli kao objavu';

  @override
  String postShareBestReps(int reps) {
    return 'najbolje $reps ponavljanja';
  }

  @override
  String postShareBestSet(String weight, int reps) {
    return 'najbolje $weight × $reps';
  }

  @override
  String get postShareCaptionHint => 'Napiši nešto o tome…';

  @override
  String postShareDaysPlanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count isplaniranih dana',
      few: '$count isplanirana dana',
      one: '1 isplaniran dan',
    );
    return '$_temp0';
  }

  @override
  String postShareExercises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vežbi',
      few: '$count vežbe',
      one: '1 vežba',
    );
    return '$_temp0';
  }

  @override
  String get postShareFutureBlocked => 'Ovo možeš da podeliš kada se desi';

  @override
  String postShareMinutes(int count) {
    return '$count min';
  }

  @override
  String postShareMoreItems(int count) {
    return '+$count još';
  }

  @override
  String postSharePer100(String unit) {
    return 'na 100 $unit';
  }

  @override
  String get postSharePerDay => 'dnevno';

  @override
  String get postSharePerServing => 'po porciji';

  @override
  String get postSharePosted => 'Podeljeno na tvom feedu';

  @override
  String get postShareRemove => 'Ne deli ovo';

  @override
  String postShareServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count porcija',
      few: '$count porcije',
      one: '1 porcija',
    );
    return '$_temp0';
  }

  @override
  String postShareSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serija',
      few: '$count serije',
      one: '1 serija',
    );
    return '$_temp0';
  }

  @override
  String get postShareShareAction => 'Podeli';

  @override
  String get postShareSharing => 'Deliš';

  @override
  String get postShareSourceUnavailable => 'Ovo više nije dostupno';

  @override
  String get postShareTypeDailyMealPlan => 'Dnevni plan';

  @override
  String get postShareTypeExercise => 'Vežba';

  @override
  String get postShareTypeFoodItem => 'Namirnica';

  @override
  String get postShareTypeGeneric => 'Objava';

  @override
  String get postShareTypeMeal => 'Obrok';

  @override
  String get postShareTypeMealPlan => 'Program ishrane';

  @override
  String get postShareTypeRecipe => 'Recept';

  @override
  String get postShareTypeRoutine => 'Program treninga';

  @override
  String get postShareTypeTraining => 'Trening';

  @override
  String get postShareTypeWorkout => 'Trening';

  @override
  String postShareWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nedelja',
      few: '$count nedelje',
      one: '1 nedelja',
    );
    return '$_temp0';
  }

  @override
  String get postShareWorkoutFinished => 'Trening je završen';

  @override
  String get postShareWorkoutLogged => 'Trening je upisan';

  @override
  String postShareWorkouts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '1 trening',
    );
    return '$_temp0';
  }

  @override
  String get postingDiscard => 'Odbaci';

  @override
  String get postingDone => 'Objavljeno';

  @override
  String get postingFailed => 'Objava nije uspela.';

  @override
  String get postingInProgress => 'Objavljivanje…';

  @override
  String postingProgressLabel(int percent) {
    return 'Objavljivanje, $percent% gotovo';
  }

  @override
  String get postingRetry => 'Pokušaj ponovo';

  @override
  String get postsAdvancedSettings => 'Napredna podešavanja';

  @override
  String get postsAllPosts => 'Sve objave';

  @override
  String get postsCollectionEmpty => 'U ovoj kolekciji još nema objava';

  @override
  String get postsCollectionName => 'Naziv kolekcije';

  @override
  String get postsCommentingIsOff => 'Komentarisanje je isključeno.';

  @override
  String get postsCommentingOffToast => 'Komentarisanje je isključeno';

  @override
  String get postsCommentingOnToast => 'Komentarisanje je uključeno';

  @override
  String get postsCreate => 'Napravi';

  @override
  String get postsDeleteCollection => 'Obriši kolekciju';

  @override
  String get postsDeleteCollectionBody =>
      'Njene objave ostaju u Svim objavama.';

  @override
  String postsDeleteCollectionTitle(String name) {
    return 'Obrisati „$name“?';
  }

  @override
  String get postsGridView => 'Prikaz mreže';

  @override
  String get postsHashtagEmpty => 'Još nema objava sa ovim heštegom';

  @override
  String get postsHideLikeCount => 'Sakrij broj reakcija';

  @override
  String get postsHideLikeCountHint =>
      'Samo ti ćeš videti koliko ljudi je reagovalo na ovu objavu.';

  @override
  String get postsLikeCountHiddenToast => 'Broj reakcija je sakriven';

  @override
  String get postsLikeCountShownToast => 'Broj reakcija je ponovo vidljiv';

  @override
  String get postsLikedByOthers => 'Sviđa se drugima';

  @override
  String get postsLikedTitle => 'Tvoje reakcije';

  @override
  String get postsListView => 'Prikaz liste';

  @override
  String get postsLocationClear => 'Obriši lokaciju';

  @override
  String get postsLocationHint => 'Dodaj lokaciju';

  @override
  String get postsLocationLabel => 'Lokacija';

  @override
  String get postsMute => 'Isključi zvuk';

  @override
  String get postsNewCollection => 'Nova kolekcija';

  @override
  String get postsNoLikedBody => 'Objave na koje reaguješ pojaviće se ovde.';

  @override
  String get postsNoLikedTitle => 'Još nema reakcija';

  @override
  String get postsNoReelsBody =>
      'Ovde se pojavljuju video snimci koje ljudi dele.';

  @override
  String get postsNoReelsTitle => 'Još nema rilsova';

  @override
  String get postsNoSavedBody =>
      'Dodirni obeleživač na objavi da je sačuvaš ovde.';

  @override
  String get postsNoSavedTitle => 'Još ništa nije sačuvano';

  @override
  String get postsPinLimit =>
      'Možeš zakačiti najviše 3 objave. Prvo otkači jednu.';

  @override
  String get postsPinToProfile => 'Zakači na profil';

  @override
  String get postsPinned => 'Zakačeno';

  @override
  String get postsPinnedToast => 'Zakačeno na tvoj profil';

  @override
  String postsPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objava',
      few: '$count objave',
      one: '$count objava',
      zero: 'Nema objava',
    );
    return '$_temp0';
  }

  @override
  String get postsReactionsAllHidden => 'Sve';

  @override
  String get postsReels => 'Rilsovi';

  @override
  String postsRemovedFrom(String name) {
    return 'Uklonjeno iz: $name';
  }

  @override
  String get postsRemovedFromSaved => 'Uklonjeno iz sačuvanih';

  @override
  String get postsRenameCollection => 'Preimenuj kolekciju';

  @override
  String get postsSave => 'Sačuvaj';

  @override
  String get postsSaveToCollection => 'Sačuvaj u kolekciju';

  @override
  String get postsSavedOnlyYou => 'Samo ti vidiš šta si sačuvao/la.';

  @override
  String get postsSavedTitle => 'Sačuvano';

  @override
  String postsSavedTo(String name) {
    return 'Sačuvano u: $name';
  }

  @override
  String get postsSavedToast => 'Sačuvano';

  @override
  String get postsShowLikeCount => 'Prikaži broj reakcija';

  @override
  String get postsTabRecent => 'Najnovije';

  @override
  String get postsTabTop => 'Najbolje';

  @override
  String get postsTurnOffCommenting => 'Isključi komentarisanje';

  @override
  String get postsTurnOffCommentingHint =>
      'Niko ne može da komentariše. Postojeći komentari ostaju vidljivi.';

  @override
  String get postsTurnOnCommenting => 'Uključi komentarisanje';

  @override
  String get postsUnmute => 'Uključi zvuk';

  @override
  String get postsUnpin => 'Otkači sa profila';

  @override
  String get postsUnpinnedToast => 'Otkačeno';

  @override
  String get postsUnsave => 'Ukloni iz sačuvanih';

  @override
  String get postsVideoUnavailable => 'Ovaj video ne može da se pusti';

  @override
  String get profileExtrasAddCloseFriend => 'Dodaj u bliske prijatelje';

  @override
  String get profileExtrasClearAll => 'Obriši sve';

  @override
  String profileExtrasCloseFriendAdded(String username) {
    return '@$username je dodat u bliske prijatelje';
  }

  @override
  String profileExtrasCloseFriendRemoved(String username) {
    return '@$username je uklonjen iz bliskih prijatelja';
  }

  @override
  String get profileExtrasCloseFriends => 'Bliski prijatelji';

  @override
  String get profileExtrasCloseFriendsSubtitle =>
      'Ko vidi tvoje priče i beleške za bliske prijatelje';

  @override
  String get profileExtrasDone => 'Gotovo';

  @override
  String profileExtrasHashtagPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objava',
      few: '$count objave',
      one: '$count objava',
    );
    return '$_temp0';
  }

  @override
  String get profileExtrasMuteBody =>
      'Neće saznati da si ga utišao. Njegove objave i priče i dalje ćeš videti na njegovom profilu.';

  @override
  String get profileExtrasMuteMenu => 'Utišaj';

  @override
  String get profileExtrasMutePosts => 'Objave';

  @override
  String get profileExtrasMuteStories => 'Priče';

  @override
  String profileExtrasMuteTitle(String username) {
    return 'Utišaj @$username';
  }

  @override
  String get profileExtrasMutedAccounts => 'Utišani nalozi';

  @override
  String get profileExtrasMutedAccountsSubtitle =>
      'Ljudi čije si objave ili priče utišao';

  @override
  String get profileExtrasMutedBoth => 'Utišane objave i priče';

  @override
  String get profileExtrasMutedEmpty => 'Nikoga nisi utišao';

  @override
  String get profileExtrasMutedEmptyBody =>
      'Utišaj nekoga sa njegovog profila da više ne vidiš njegove objave ili priče, bez otpraćivanja. Neće saznati.';

  @override
  String get profileExtrasMutedMenu => 'Utišano';

  @override
  String get profileExtrasMutedPosts => 'Utišane objave';

  @override
  String get profileExtrasMutedStories => 'Utišane priče';

  @override
  String get profileExtrasQrCameraUnavailable => 'Kamera nije dostupna.';

  @override
  String get profileExtrasQrCopyLink => 'Kopiraj link';

  @override
  String get profileExtrasQrHint =>
      'Prijatelji mogu da skeniraju ovaj kod u aplikaciji Gym Bro i otvore tvoj profil.';

  @override
  String get profileExtrasQrLinkCopied => 'Link je kopiran';

  @override
  String get profileExtrasQrNotAProfile => 'To nije kod Gym Bro profila';

  @override
  String profileExtrasQrNotFound(String username) {
    return 'Nije pronađen @$username';
  }

  @override
  String get profileExtrasQrScan => 'Skeniraj QR kod';

  @override
  String profileExtrasQrSemantics(String username) {
    return 'QR kod za @$username';
  }

  @override
  String get profileExtrasQrSubtitle =>
      'Neka te prijatelji pronađu skeniranjem';

  @override
  String get profileExtrasQrTitle => 'QR kod';

  @override
  String get profileExtrasRecentSearches => 'Nedavno';

  @override
  String get profileExtrasRemoveCloseFriend => 'Ukloni iz bliskih prijatelja';

  @override
  String get profileExtrasRemoveRecent => 'Ukloni';

  @override
  String get profileExtrasSaved => 'Sačuvano';

  @override
  String get profileExtrasSavedSubtitle =>
      'Objave koje si sačuvao i tvoje kolekcije';

  @override
  String get profileExtrasUnmute => 'Ukloni utišavanje';

  @override
  String profileExtrasUnmutedSnack(String username) {
    return 'Više nije utišan @$username';
  }

  @override
  String get profileExtrasWebsite => 'Veb sajt';

  @override
  String get profileExtrasWebsiteHint => 'tvojsajt.com';

  @override
  String get profileExtrasWebsiteInvalid =>
      'Unesi veb adresu, npr. tvojsajt.com';

  @override
  String get profileExtrasYourActivity => 'Tvoja aktivnost';

  @override
  String get profileExtrasYourActivitySubtitle =>
      'Objave koje su ti se svidele ili na koje si reagovao';

  @override
  String get reactionAngry => 'Ljuto';

  @override
  String get reactionCelebrate => 'Slavlje';

  @override
  String get reactionClap => 'Aplauz';

  @override
  String reactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reakcija',
      few: '$count reakcije',
      one: '1 reakcija',
    );
    return '$_temp0';
  }

  @override
  String get reactionFire => 'Vatra';

  @override
  String get reactionHaha => 'Haha';

  @override
  String get reactionLike => 'Sviđa mi se';

  @override
  String get reactionLove => 'Volim';

  @override
  String get reactionPickerHint => 'Zadržite za izbor reakcije';

  @override
  String get reactionSad => 'Tužno';

  @override
  String get reactionStrong => 'Snaga';

  @override
  String get reactionWow => 'Vau';

  @override
  String get rolesBecameTrainer =>
      'Sada ste trener. Trenerski alati su na početnoj.';

  @override
  String get rolesBecomeTrainerBody =>
      'Dobićete trenerske alate u početnom meniju: časove, rasporede i klijente. Da biste bili navedeni kao trener u teretani, vlasnik vas poziva, a vi prihvatate.';

  @override
  String get rolesBecomeTrainerConfirm => 'Postani trener';

  @override
  String get rolesBecomeTrainerTitle => 'Postati trener?';

  @override
  String get rolesFormApply => 'Pošalji na proveru';

  @override
  String get rolesFormBio => 'O nama';

  @override
  String get rolesFormDeleteMessage =>
      'Ovo trajno briše biznis sa članovima, članarinama, fakturama, proizvodima, timom i objavama.';

  @override
  String get rolesFormGymHint => 'Članarine, časovi, prijave';

  @override
  String get rolesFormIntro =>
      'Predstavite svoju teretanu ili prodavnicu. Naš tim proverava svaki novi biznis pre nego što postane vidljiv; profil možete dovršiti u međuvremenu.';

  @override
  String get rolesFormPhone => 'Telefon';

  @override
  String get rolesFormPickSide => 'Izaberite teretanu, prodavnicu ili oboje';

  @override
  String get rolesFormShopHint => 'Proizvodi i porudžbine';

  @override
  String get rolesFormSides => 'Šta je';

  @override
  String get rolesFormSidesHint =>
      'Biznis može biti oboje. Bilo koje možete uključiti ili isključiti kasnije.';

  @override
  String get rolesFormSubmittedBody =>
      'Javićemo vam kada bude odobreno. Do tada ga možete naći u odeljku Moje teretane i prodavnice i nastaviti da uređujete profil.';

  @override
  String get rolesFormSubmittedTitle => 'Poslato na proveru';

  @override
  String get rolesFormWebsite => 'Veb-sajt';

  @override
  String get rolesFormWebsiteInvalid => 'Počnite sa http:// ili https://';

  @override
  String get rolesHubBuyMembershipSubtitle => 'Učlanite se ili produžite';

  @override
  String get rolesHubFindSubtitle => 'Pretraga po nazivu ili mestu';

  @override
  String get rolesHubMyGyms => 'Moje teretane';

  @override
  String get rolesInviteAccept => 'Prihvati';

  @override
  String get rolesInviteDecline => 'Odbij';

  @override
  String rolesInviteToJoin(String business, String role) {
    return '$business vas poziva da se pridružite kao $role.';
  }

  @override
  String rolesInvitedAs(String role) {
    return 'Pozvan · $role';
  }

  @override
  String rolesInvitesAs(String role) {
    return 'Pridružite se kao: $role';
  }

  @override
  String get rolesInvitesDeclined => 'Poziv je odbijen';

  @override
  String get rolesInvitesEmpty => 'Nema otvorenih poziva';

  @override
  String rolesInvitesFrom(String name, String role) {
    return '$name vas poziva da se pridružite kao: $role';
  }

  @override
  String rolesInvitesJoined(String business) {
    return 'Pridružili ste se: $business';
  }

  @override
  String get rolesInvitesTitle => 'Pozivi u tim';

  @override
  String get rolesInvitesTrainerNote =>
      'Prihvatanjem uključujete trenerske alate i bićete navedeni kao trener tamo.';

  @override
  String get rolesKindGym => 'Teretana';

  @override
  String get rolesKindGymAndShop => 'Teretana i prodavnica';

  @override
  String get rolesKindShop => 'Prodavnica';

  @override
  String get rolesManage => 'Upravljaj';

  @override
  String get rolesManageBlockedTitle => 'Blokirano';

  @override
  String get rolesManageEditProfile => 'Uredi profil';

  @override
  String get rolesManageEditProfileSubtitle =>
      'Naziv, logo, opis, radno vreme, kontakt';

  @override
  String get rolesManageGymDashboard => 'Kontrolna tabla teretane';

  @override
  String get rolesManageGymDashboardSubtitle =>
      'Članovi, članarine, fakture, raspored, prijave';

  @override
  String get rolesManageLeave => 'Napusti tim';

  @override
  String get rolesManageLeaveBody =>
      'Izgubićete sve uloge koje ovde imate. Vlasnik vas može ponovo pozvati.';

  @override
  String rolesManageLeaveTitle(String business) {
    return 'Napustiti $business?';
  }

  @override
  String get rolesManagePendingBody =>
      'Naš tim proverava ovaj biznis. U međuvremenu možete dovršiti profil; tim, članarine, proizvodi i objave se otključavaju nakon odobrenja.';

  @override
  String get rolesManagePendingTitle => 'Čeka proveru';

  @override
  String get rolesManagePosts => 'Objave';

  @override
  String get rolesManagePostsSubtitle => 'Objavljujte u ime biznisa';

  @override
  String get rolesManageProductsSubtitle =>
      'Dodajte i uređujte ono što prodajete';

  @override
  String get rolesManageProfileGroup => 'Profil i tim';

  @override
  String get rolesManageRejectedHint =>
      'Ispravite navedeno u profilu, pa pošaljite ponovo.';

  @override
  String get rolesManageRejectedTitle => 'Nije odobreno';

  @override
  String get rolesManageResubmit => 'Ponovo pošalji na proveru';

  @override
  String get rolesManageResubmitted => 'Poslato na proveru';

  @override
  String get rolesManageScheduleSubtitle => 'Časovi i smene u ovoj teretani';

  @override
  String get rolesManageTeam => 'Tim';

  @override
  String get rolesManageTeamSubtitle => 'Ko vodi ovo mesto';

  @override
  String get rolesManageTeamSubtitleOwner =>
      'Pozovite osoblje, trenere i suvlasnike';

  @override
  String get rolesManageViewProfile => 'Prikaži profil';

  @override
  String get rolesMenuAdmin => 'Administracija';

  @override
  String get rolesMenuBecomeTrainer => 'Postani trener';

  @override
  String get rolesMenuBecomeTrainerSubtitle =>
      'Časovi, klijenti i alati za ljude koje treniraš';

  @override
  String get rolesMenuBuyMembership => 'Kupi članarinu';

  @override
  String get rolesMenuDoMore => 'Uradi više';

  @override
  String rolesMenuInvitesBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imate $count poziva u tim',
      few: 'Imate $count poziva u tim',
      one: 'Pozvani ste da se pridružite timu',
    );
    return '$_temp0';
  }

  @override
  String get rolesMenuInvitesReview => 'Pogledaj';

  @override
  String get rolesMenuMemberships => 'Članarine i porudžbine';

  @override
  String get rolesMenuMyBusinesses => 'Moje teretane i prodavnice';

  @override
  String get rolesMenuMyShifts => 'Moje smene';

  @override
  String get rolesMenuNutrition => 'Ishrana';

  @override
  String get rolesMenuOwnerOverview => 'Pregled za vlasnike';

  @override
  String get rolesMenuRegisterBusiness => 'Registruj teretanu ili prodavnicu';

  @override
  String get rolesMenuRegisterBusinessSubtitle =>
      'Naš tim je proverava pre nego što postane vidljiva';

  @override
  String get rolesMenuRegisterBusinessSubtitleAdmin => 'Odmah postaje vidljiva';

  @override
  String get rolesMenuReviewQueue => 'Zahtevi za verifikaciju';

  @override
  String get rolesMenuTrainer => 'Trener';

  @override
  String get rolesMenuTrainerClasses => 'Moji časovi';

  @override
  String get rolesMenuTrainerClients => 'Klijenti';

  @override
  String get rolesMenuTrainerSessions => 'Vođeni treninzi';

  @override
  String get rolesMenuTrainerTimetables => 'Rasporedi';

  @override
  String get rolesMenuTraining => 'Trening';

  @override
  String get rolesMiscManageTeam => 'Upravljaj timom';

  @override
  String get rolesMiscMember => 'Član';

  @override
  String get rolesMiscOwner => 'Vlasnik';

  @override
  String get rolesMiscOwnerOf => 'Vlasnik:';

  @override
  String get rolesMiscStaff => 'Osoblje';

  @override
  String get rolesMiscSuperUser => 'Super korisnik';

  @override
  String get rolesMiscSuperUserHint =>
      'Odobrava biznise i upravlja korisnicima';

  @override
  String get rolesMiscTeam => 'Tim';

  @override
  String rolesMiscTeamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova tima',
      few: '$count člana tima',
      one: '1 član tima',
    );
    return '$_temp0';
  }

  @override
  String get rolesMiscTeamHint =>
      'Vlasnici, osoblje i treneri, i otvorene pozivnice';

  @override
  String get rolesMiscTrainer => 'Trener';

  @override
  String get rolesMiscTrainerAt => 'Trener u';

  @override
  String get rolesProfileAllPosts => 'Prikaži sve';

  @override
  String get rolesProfileFollow => 'Prati';

  @override
  String rolesProfileFollowers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pratilaca',
      few: '$count pratioca',
      one: '1 pratilac',
    );
    return '$_temp0';
  }

  @override
  String get rolesProfileFollowing => 'Pratite';

  @override
  String get rolesProfileMemberships => 'Članarine';

  @override
  String get rolesProfileOwners => 'Vlasnici';

  @override
  String get rolesProfilePosts => 'Objave';

  @override
  String get rolesProfileProducts => 'Proizvodi';

  @override
  String get rolesProfileTrainers => 'Treneri';

  @override
  String get rolesProfileYouAre => 'Vi ste';

  @override
  String rolesReviewApplied(String date) {
    return 'Prijavljeno $date';
  }

  @override
  String get rolesReviewApprove => 'Odobri';

  @override
  String get rolesReviewBlock => 'Blokiraj';

  @override
  String rolesReviewBlockTitle(String business) {
    return 'Blokirati $business?';
  }

  @override
  String rolesReviewDone(String business, String status) {
    return '$business: $status';
  }

  @override
  String get rolesReviewEmpty => 'Ovde nema ničega';

  @override
  String rolesReviewNote(String note) {
    return 'Napomena: $note';
  }

  @override
  String get rolesReviewReason => 'Razlog';

  @override
  String get rolesReviewReasonHint => 'Vlasnik vidi ovo';

  @override
  String get rolesReviewReject => 'Odbij';

  @override
  String rolesReviewRejectTitle(String business) {
    return 'Odbiti $business?';
  }

  @override
  String get rolesReviewUnblock => 'Ponovo odobri';

  @override
  String get rolesRoleCoOwner => 'Suvlasnik';

  @override
  String get rolesRoleOwner => 'Vlasnik';

  @override
  String get rolesRoleStaff => 'Osoblje';

  @override
  String get rolesRoleTrainer => 'Trener';

  @override
  String get rolesSearchAll => 'Sve';

  @override
  String get rolesSearchEmpty => 'Ništa nije pronađeno';

  @override
  String get rolesSearchHint => 'Naziv ili lokacija';

  @override
  String get rolesSearchTitle => 'Pronađi teretane i prodavnice';

  @override
  String get rolesSettingsStopTrainer => 'Prestani';

  @override
  String rolesSettingsStopTrainerBody(String gyms) {
    return 'Prestaćete da budete trener i u: $gyms. Klijenti i časovi ostaju.';
  }

  @override
  String get rolesSettingsStopTrainerTitle => 'Prestati da budete trener?';

  @override
  String get rolesSettingsTrainer => 'Ja sam trener';

  @override
  String get rolesSettingsTrainerSubtitle =>
      'Trenerski alati u početnom meniju';

  @override
  String get rolesStatusApproved => 'Odobreno';

  @override
  String get rolesStatusBlocked => 'Blokirano';

  @override
  String get rolesStatusPending => 'Čeka proveru';

  @override
  String get rolesStatusRejected => 'Nije odobreno';

  @override
  String rolesTeamActionsFor(String name) {
    return 'Radnje za $name';
  }

  @override
  String rolesTeamAddRoleSelf(String role) {
    return 'Dodaj mi i ulogu: $role';
  }

  @override
  String get rolesTeamByEmail => 'Putem e-pošte';

  @override
  String get rolesTeamByEmailHint =>
      'Za nekoga ko je već na Gym Bro dovoljna je e-pošta. Za novu osobu dodajte i ime i korisničko ime; dobiće e-poruku za pravljenje naloga, a zatim poziv.';

  @override
  String rolesTeamCancelInvite(String role) {
    return 'Otkaži poziv: $role';
  }

  @override
  String get rolesTeamEmail => 'E-pošta';

  @override
  String get rolesTeamExplainer =>
      'Vlasnici i treneri se vide na javnom profilu, osoblje ne. Novi ljudi se pridružuju kada prihvate poziv.';

  @override
  String get rolesTeamFindPerson => 'Na Gym Bro';

  @override
  String get rolesTeamFirstName => 'Ime';

  @override
  String get rolesTeamInvite => 'Pozovi';

  @override
  String rolesTeamInviteAs(String role) {
    return 'Pozovi kao: $role';
  }

  @override
  String get rolesTeamInviteRole => 'Kao';

  @override
  String get rolesTeamInviteSent => 'Poziv je poslat';

  @override
  String rolesTeamInviteTitle(String business) {
    return 'Poziv u $business';
  }

  @override
  String get rolesTeamLastName => 'Prezime';

  @override
  String get rolesTeamOwnerHint =>
      'Sve što vlasnik može, uključujući tim, cene i brisanje biznisa.';

  @override
  String rolesTeamRemoveAs(String role) {
    return 'Ukloni kao: $role';
  }

  @override
  String get rolesTeamRoleAdded => 'Uloga je dodata';

  @override
  String get rolesTeamSendInvite => 'Pošalji poziv';

  @override
  String get rolesTeamStaffHint =>
      'Recepcija i prodavnica: članovi, članarine, fakture, proizvodi, porudžbine i profil. Ne prikazuje se na profilu.';

  @override
  String rolesTeamStopBeing(String role) {
    return 'Prestani da budeš: $role';
  }

  @override
  String rolesTeamTitle(String business) {
    return 'Tim · $business';
  }

  @override
  String get rolesTeamTrainerHint =>
      'Drži časove, trenira članove i objavljuje. Na profilu piše \"Trener u\".';

  @override
  String get rolesTeamUsername => 'Korisničko ime';

  @override
  String rolesTeamYou(String name) {
    return '$name (vi)';
  }

  @override
  String get rolesVerified => 'Verifikovao Gym Bro';

  @override
  String get settingsLanguage => 'Jezik';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageSerbian => 'Srpski';

  @override
  String get settingsLanguageSystem => 'Podrazumevani jezik sistema';

  @override
  String get shareBusinessAction => 'Podeli';

  @override
  String get shareProductAction => 'Podeli proizvod';

  @override
  String get shareProfileAction => 'Podeli profil';

  @override
  String get shareSendAction => 'Pošalji';

  @override
  String get shareSheetAddToStory => 'Dodaj u priču';

  @override
  String shareSheetFailed(String error) {
    return 'Slanje nije uspelo: $error';
  }

  @override
  String shareSheetGroupMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count članova',
      few: '$count člana',
      one: '1 član',
    );
    return '$_temp0';
  }

  @override
  String get shareSheetLoadFailed => 'Ćaskanja nije moguće učitati';

  @override
  String get shareSheetMessageHint => 'Napišite poruku…';

  @override
  String get shareSheetNoChats =>
      'Još nema ćaskanja — potražite nekoga kome ćete ovo poslati.';

  @override
  String get shareSheetNoResults => 'Nema rezultata';

  @override
  String get shareSheetPeople => 'Ljudi';

  @override
  String get shareSheetRecent => 'Nedavna ćaskanja';

  @override
  String get shareSheetSearchHint => 'Pretraži ljude';

  @override
  String get shareSheetSend => 'Pošalji';

  @override
  String shareSheetSendTo(int count) {
    return 'Pošalji ($count)';
  }

  @override
  String shareSheetSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poslato u $count ćaskanja',
      few: 'Poslato u $count ćaskanja',
      one: 'Poslato',
    );
    return '$_temp0';
  }

  @override
  String get shareSheetShareAsPost => 'Podeli kao objavu';

  @override
  String shareSheetSomeFailed(String names) {
    return 'Nije poslato: $names';
  }

  @override
  String get shareSheetTitle => 'Podeli';

  @override
  String get sharedExpiredStoryBody => 'Priče su vidljive samo 24 sata.';

  @override
  String get sharedExpiredStoryTitle => 'Priča je istekla';

  @override
  String get sharedKindGym => 'Teretana';

  @override
  String get sharedKindPost => 'Objava';

  @override
  String get sharedKindProduct => 'Proizvod';

  @override
  String get sharedKindProfile => 'Profil';

  @override
  String get sharedKindShop => 'Prodavnica';

  @override
  String get sharedKindStory => 'Priča';

  @override
  String get sharedLoading => 'Učitavanje…';

  @override
  String sharedPostOf(String name) {
    return 'Objava – $name';
  }

  @override
  String get sharedPreviewBusiness => 'Podelio/la je stranicu';

  @override
  String get sharedPreviewDayPlan => 'Podelio/la je dnevni plan';

  @override
  String get sharedPreviewExercise => 'Podelio/la je vežbu';

  @override
  String get sharedPreviewFood => 'Podelio/la je namirnicu';

  @override
  String get sharedPreviewMeal => 'Podelio/la je obrok';

  @override
  String get sharedPreviewMealPlan => 'Podelio/la je program ishrane';

  @override
  String get sharedPreviewPost => 'Podelio/la je objavu';

  @override
  String get sharedPreviewProduct => 'Podelio/la je proizvod';

  @override
  String get sharedPreviewProfile => 'Podelio/la je profil';

  @override
  String get sharedPreviewRecipe => 'Podelio/la je recept';

  @override
  String get sharedPreviewRoutine => 'Podelio/la je program treninga';

  @override
  String get sharedPreviewStory => 'Podelio/la je priču';

  @override
  String get sharedPreviewWorkout => 'Podelio/la je trening';

  @override
  String get sharedPrivateChip => 'Privatan nalog';

  @override
  String get sharedPrivateItemBody =>
      'Vide ga samo autor i oni sa kojima je podeljeno.';

  @override
  String sharedPrivateItemTitle(String kind) {
    return '$kind – privatno';
  }

  @override
  String get sharedPrivatePostBody =>
      'Samo odobreni pratioci mogu da vide ovu objavu.';

  @override
  String get sharedPrivatePostTitle => 'Ovaj nalog je privatan';

  @override
  String get sharedPrivateStoryBody =>
      'Samo odobreni pratioci mogu da vide ovu priču.';

  @override
  String get sharedPrivateStoryTitle => 'Ova priča je privatna';

  @override
  String get sharedStoryExpiredShort => 'Priča je istekla';

  @override
  String get sharedStoryGoneShort => 'Priča nije dostupna';

  @override
  String sharedStoryOf(String name) {
    return 'Priča – $name';
  }

  @override
  String sharedStoryReactedPreview(String emoji) {
    return 'Reagovao/la je sa $emoji na priču';
  }

  @override
  String get sharedStoryReactedTheirs => 'Reagovali ste na njegovu/njenu priču';

  @override
  String get sharedStoryReactedYours => 'Reagovao/la je na vašu priču';

  @override
  String sharedStoryRepliedPreview(String text) {
    return 'Odgovor na priču: $text';
  }

  @override
  String get sharedStoryRepliedTheirs =>
      'Odgovorili ste na njegovu/njenu priču';

  @override
  String get sharedStoryRepliedYours => 'Odgovorio/la je na vašu priču';

  @override
  String get sharedUnavailableAccountTitle => 'Nalog nije dostupan';

  @override
  String get sharedUnavailableBody =>
      'Ovaj sadržaj je uklonjen ili ga više ne možete videti.';

  @override
  String get sharedUnavailablePostTitle => 'Objava nije dostupna';

  @override
  String get sharedUnavailableStoryTitle => 'Priča nije dostupna';

  @override
  String get sharedUnavailableTitle => 'Više nije dostupno';

  @override
  String get shellActivateAccount => 'Aktiviraj nalog';

  @override
  String get shellActivateInviteIntro =>
      'Unesi šestocifreni kod iz imejla sa pozivnicom, svoju imejl adresu i lozinku koju želiš da koristiš.';

  @override
  String get shellActivateInviteTitle => 'Aktiviraj pozivnicu';

  @override
  String get shellAddUser => 'Dodaj korisnika';

  @override
  String get shellAlreadyYourEmail => 'To je već tvoj imejl';

  @override
  String get shellAuthEmail => 'Imejl';

  @override
  String get shellAuthFirstName => 'Ime';

  @override
  String get shellAuthInvalidEmail => 'Unesi ispravan imejl';

  @override
  String get shellAuthLastName => 'Prezime';

  @override
  String get shellAuthPassword => 'Lozinka';

  @override
  String shellAuthPasswordMin(int count) {
    return 'Najmanje $count karaktera';
  }

  @override
  String get shellAuthUsername => 'Korisničko ime';

  @override
  String get shellAvatarAdd => 'Dodaj profilnu fotografiju';

  @override
  String get shellAvatarChange => 'Promeni profilnu fotografiju';

  @override
  String get shellChange => 'Promeni';

  @override
  String get shellChangeEmail => 'Promeni imejl';

  @override
  String get shellChangeEmailIntro =>
      'Poslaćemo link za potvrdu na novu adresu. Imejl će se promeniti kada ga otvoriš.';

  @override
  String get shellChangePassword => 'Promeni lozinku';

  @override
  String get shellChats => 'Poruke';

  @override
  String shellChatsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poruke, $count nepročitanih razgovora',
      few: 'Poruke, $count nepročitana razgovora',
      one: 'Poruke, 1 nepročitan razgovor',
    );
    return '$_temp0';
  }

  @override
  String get shellCheckEmailBody =>
      'Poslali smo ti link za potvrdu. Potvrdi imejl pre prijave.';

  @override
  String get shellCheckEmailTitle => 'Proveri imejl';

  @override
  String get shellClearSearch => 'Obriši pretragu';

  @override
  String get shellConfirmNewEmailTitle => 'Potvrdi novi imejl';

  @override
  String get shellConfirmNewPassword => 'Potvrdi novu lozinku';

  @override
  String get shellConfirmPassword => 'Potvrdi lozinku';

  @override
  String get shellContinueWithGoogle => 'Nastavi sa Google nalogom';

  @override
  String shellCouldNotOpenUrl(String url) {
    return 'Nije moguće otvoriti $url';
  }

  @override
  String get shellCreateAccount => 'Napravi nalog';

  @override
  String get shellCreateUser => 'Napravi korisnika';

  @override
  String get shellCurrentPassword => 'Trenutna lozinka';

  @override
  String get shellDeleteAccount => 'Obriši nalog';

  @override
  String get shellDeleteAccountFailed => 'Brisanje naloga nije uspelo';

  @override
  String get shellDeleteAccountMessage =>
      'Ovim se trajno brišu tvoj nalog, članarine i istorija plaćanja. Ovo se ne može poništiti.';

  @override
  String get shellDeleteAccountSubtitle => 'Trajno ukloni svoj nalog';

  @override
  String get shellDeleteAccountTitle => 'Obrisati nalog?';

  @override
  String get shellDeleteConfirmWord => 'OBRIŠI';

  @override
  String shellDeleteUserMessage(String name) {
    return 'Ovim se trajno brišu nalog, članarine i istorija plaćanja korisnika $name. Ovo se ne može poništiti.';
  }

  @override
  String shellDeleteUserTitle(String name) {
    return 'Obrisati korisnika $name?';
  }

  @override
  String shellEditUser(String name) {
    return 'Izmeni korisnika $name';
  }

  @override
  String get shellEditUserTitle => 'Izmena korisnika';

  @override
  String get shellForgotPasswordIntro =>
      'Unesi imejl i poslaćemo ti link za resetovanje lozinke.';

  @override
  String get shellForgotPasswordLink => 'Zaboravio si lozinku?';

  @override
  String get shellForgotPasswordTitle => 'Zaboravljena lozinka';

  @override
  String get shellGoToLogin => 'Idi na prijavu';

  @override
  String get shellGoogleFailed => 'Prijava preko Google naloga nije uspela';

  @override
  String get shellGoogleNoIdToken => 'Google nije vratio ID token';

  @override
  String get shellGoogleNotSupported =>
      'Prijava preko Google naloga nije podržana na ovom uređaju';

  @override
  String get shellHaveAccountLogIn => 'Već imaš nalog? Prijavi se';

  @override
  String get shellHaveInviteCode => 'Imaš kod pozivnice?';

  @override
  String get shellHidePassword => 'Sakrij lozinku';

  @override
  String get shellHidePasswords => 'Sakrij lozinke';

  @override
  String get shellHomeBackToLogin => 'Nazad na prijavu';

  @override
  String get shellHomeLogOut => 'Odjavi se';

  @override
  String get shellHomeNotifications => 'Obaveštenja';

  @override
  String shellHomeNotificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obaveštenja, $count nepročitanih',
      few: 'Obaveštenja, $count nepročitana',
      one: 'Obaveštenja, $count nepročitano',
    );
    return '$_temp0';
  }

  @override
  String get shellHomeProfileLoadFailed => 'Učitavanje profila nije uspelo';

  @override
  String get shellHomeReturnToAdmin => 'Nazad na admin nalog';

  @override
  String shellHomeViewingAs(String name) {
    return 'Prikaz kao $name';
  }

  @override
  String get shellHubCheckIn => 'Prijava dolaska';

  @override
  String get shellHubCheckInSubtitle => 'Pokaži svoj kod na recepciji';

  @override
  String get shellHubClassesSubtitle => 'Pregledaj i rezerviši grupne časove';

  @override
  String get shellHubExercises => 'Vežbe';

  @override
  String get shellHubFoodDiary => 'Dnevnik ishrane';

  @override
  String get shellHubMealPlans => 'Planovi ishrane';

  @override
  String get shellHubProgress => 'Napredak';

  @override
  String get shellHubSessions => 'Sesije';

  @override
  String get shellHubStore => 'Prodavnica';

  @override
  String get shellHubStoreSubtitle => 'Suplementi, oprema i tvoje porudžbine';

  @override
  String get shellHubWorkouts => 'Treninzi';

  @override
  String get shellImageAddPhoto => 'Dodaj fotografiju';

  @override
  String get shellImageChange => 'Promeni fotografiju';

  @override
  String get shellImageChooseFromGallery => 'Izaberi iz galerije';

  @override
  String get shellImageTakePhoto => 'Fotografiši';

  @override
  String shellImageUploadFailed(String error) {
    return 'Otpremanje nije uspelo: $error';
  }

  @override
  String get shellImageUploading => 'Otpremanje fotografije';

  @override
  String shellImpersonateBody(String email) {
    return 'Videćeš aplikaciju tačno kao $email i moći ćeš da radiš u njegovo ime. Ovo se beleži u dnevniku aktivnosti. Koristi „Nazad na admin nalog“ (ili se odjavi) da se vratiš na svoj nalog.';
  }

  @override
  String get shellImpersonateConfirm => 'Prijavi se kao korisnik';

  @override
  String shellImpersonateTitle(String name) {
    return 'Prijaviti se kao $name?';
  }

  @override
  String get shellInvitationTitle => 'Pozivnica';

  @override
  String shellInviteAccept(String entity) {
    return 'Prihvati — pridruži se timu $entity';
  }

  @override
  String get shellInviteAccepted => 'Prihvaćeno';

  @override
  String shellInviteBody(String entity, String role) {
    return 'Pozvan si da radiš u timu $entity kao $role.';
  }

  @override
  String get shellInviteCode => 'Kod pozivnice';

  @override
  String get shellInviteCodeHint => 'Šestocifreni kod';

  @override
  String get shellInviteCodeInvalid => 'Unesi šestocifreni kod';

  @override
  String get shellInviteDecline => 'Odbij';

  @override
  String get shellInviteDeclined => 'Odbio si ovu pozivnicu';

  @override
  String get shellInviteDeclinedChip => 'Odbijeno';

  @override
  String shellInviteJoined(String entity, String role) {
    return 'Pridružio si se timu $entity kao $role';
  }

  @override
  String get shellInviteOrganisationFallback => 'organizacije';

  @override
  String get shellInvitePending => 'Čeka odgovor';

  @override
  String get shellInvoices => 'Fakture';

  @override
  String get shellLoadMore => 'Učitaj još';

  @override
  String get shellLogIn => 'Prijavi se';

  @override
  String get shellLogInInstead => 'Prijavi se umesto toga';

  @override
  String get shellMarkAllRead => 'Označi sve kao pročitano';

  @override
  String get shellMuteBilling => 'Plaćanja';

  @override
  String get shellMuteBillingDescription =>
      'Fakture, uplate i članarine koje ističu';

  @override
  String get shellMuteClasses => 'Časovi';

  @override
  String get shellMuteClassesDescription =>
      'Podsetnici, izmene i otkazivanja časova';

  @override
  String get shellMuteCoaching => 'Trening sa trenerom';

  @override
  String get shellMuteCoachingDescription =>
      'Dodeljene rutine i planovi, komentari na treninge';

  @override
  String get shellMuteCommunity => 'Zajednica';

  @override
  String get shellMuteCommunityDescription =>
      'Vesti iz teretane, komentari, odgovori i reakcije na tvoje objave';

  @override
  String get shellMuteFootnote =>
      'Pozivnice uvek stižu. Utišana obaveštenja se i dalje prikazuju u aplikaciji.';

  @override
  String get shellMuteMessages => 'Poruke';

  @override
  String get shellMuteMessagesDescription => 'Nove poruke i dodavanje u grupe';

  @override
  String get shellMuteShop => 'Prodavnica';

  @override
  String get shellMuteShopDescription =>
      'Status porudžbina, nove porudžbine i dopune zaliha';

  @override
  String get shellMuteSocial => 'Pratioci i prijatelji';

  @override
  String get shellMuteSocialDescription =>
      'Novi pratioci, zahtevi za praćenje i prijateljstvo';

  @override
  String get shellMuteStaff => 'Osoblje';

  @override
  String get shellMuteStaffDescription => 'Smene i novi ljudi u tvom biznisu';

  @override
  String get shellMyMembership => 'Moja članarina';

  @override
  String get shellMyMembershipSubtitle => 'Plan, plaćanje i računi';

  @override
  String get shellMyOrders => 'Moje porudžbine';

  @override
  String get shellMyOrdersSubtitle => 'Porudžbine iz prodavnice i preuzimanja';

  @override
  String get shellMyProgress => 'Moj napredak';

  @override
  String get shellMyProgressSubtitle => 'Dizanja, telesna težina i nizovi';

  @override
  String get shellNewEmail => 'Novi imejl';

  @override
  String get shellNewPassword => 'Nova lozinka';

  @override
  String get shellNewUserTitle => 'Novi korisnik';

  @override
  String get shellNoAccountSignUp => 'Nemaš nalog? Registruj se';

  @override
  String shellNoLongerMember(String name) {
    return '$name više nije član';
  }

  @override
  String get shellNoNotifications => 'Još nema obaveštenja';

  @override
  String get shellNoUsers => 'Još nema korisnika';

  @override
  String get shellNoUsersFound => 'Nema pronađenih korisnika';

  @override
  String get shellNotificationUnread => 'Nepročitano';

  @override
  String get shellOffline => 'Nisi na mreži — prikazuju se sačuvani podaci';

  @override
  String shellOfflinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nisi na mreži — prikazuju se sačuvani podaci · $count izmena čeka sinhronizaciju',
      few:
          'Nisi na mreži — prikazuju se sačuvani podaci · $count izmene čekaju sinhronizaciju',
      one:
          'Nisi na mreži — prikazuju se sačuvani podaci · $count izmena čeka sinhronizaciju',
    );
    return '$_temp0';
  }

  @override
  String get shellOr => 'ili';

  @override
  String get shellOwnerAllInvoices => 'Sve fakture';

  @override
  String get shellPasswordChanged => 'Lozinka je promenjena';

  @override
  String get shellPasswordsDontMatch => 'Lozinke se ne poklapaju';

  @override
  String get shellPlatformOverview => 'Pregled platforme';

  @override
  String get shellProfileUpdated => 'Profil je ažuriran';

  @override
  String get shellPushChannelDescription =>
      'Podsetnici za časove, porudžbine, članarine i poruke';

  @override
  String get shellPushNotifications => 'Push obaveštenja';

  @override
  String get shellPushNotificationsSubtitle => 'Upozorenja na ovom telefonu';

  @override
  String get shellPushUnavailable =>
      'Push obaveštenja nisu dostupna u ovoj verziji. Sve ćeš i dalje naći pod ikonom zvona; ova podešavanja važe na uređajima koji podržavaju push.';

  @override
  String shellResetLinkSent(String email) {
    return 'Poslali smo link za resetovanje lozinke na $email.';
  }

  @override
  String get shellResetPasswordIntro => 'Unesi novu lozinku za svoj nalog.';

  @override
  String get shellResetPasswordTitle => 'Resetovanje lozinke';

  @override
  String get shellSaveChanges => 'Sačuvaj izmene';

  @override
  String get shellSendLink => 'Pošalji link';

  @override
  String get shellSendMePushesAbout => 'Šalji mi obaveštenja o';

  @override
  String get shellSendResetLink => 'Pošalji link za resetovanje';

  @override
  String get shellSetNewPassword => 'Postavi novu lozinku';

  @override
  String get shellSettings => 'Podešavanja';

  @override
  String get shellSettingsAccount => 'Nalog';

  @override
  String get shellSettingsAppearance => 'Izgled';

  @override
  String shellSettingsSaveFailed(String error) {
    return 'Čuvanje nije uspelo: $error';
  }

  @override
  String get shellSettingsSubtitle => 'Tema, jedinice, obaveštenja, nalog';

  @override
  String get shellSettingsTheme => 'Tema';

  @override
  String get shellSettingsUnits => 'Jedinice';

  @override
  String get shellSettingsWeight => 'Težina';

  @override
  String get shellShowMore => 'Prikaži još';

  @override
  String get shellShowPassword => 'Prikaži lozinku';

  @override
  String get shellShowPasswords => 'Prikaži lozinke';

  @override
  String get shellSignInAsThisUser => 'Prijavi se kao ovaj korisnik';

  @override
  String get shellSignUp => 'Registruj se';

  @override
  String get shellSignupEmailTaken => 'Nalog sa ovim imejlom već postoji.';

  @override
  String get shellSignupEnterCode => 'Unesi kod';

  @override
  String shellSignupPendingInviteBody(String email) {
    return 'Nalog za $email je već napravljen preko pozivnice. Ponovo smo poslali imejl sa pozivnicom — unesi šestocifreni kod iz njega da aktiviraš nalog.';
  }

  @override
  String get shellSignupPendingInviteTitle => 'Imaš pozivnicu na čekanju';

  @override
  String get shellStatsActiveMemberships => 'Aktivne članarine';

  @override
  String shellStatsEndsInDays(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'za $days dana ($date)',
      few: 'za $days dana ($date)',
      one: 'za $days dan ($date)',
    );
    return '$_temp0';
  }

  @override
  String shellStatsEndsOn(String gym, String when) {
    return '$gym · ističe $when';
  }

  @override
  String get shellStatsEndsToday => 'danas';

  @override
  String get shellStatsEndsTomorrow => 'sutra';

  @override
  String get shellStatsExpiringSoon => 'Uskoro ističu';

  @override
  String shellStatsGymCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teretana',
      few: '$count teretane',
      one: '$count teretana',
    );
    return '$_temp0';
  }

  @override
  String get shellStatsInvoicesThisMonth => 'Fakture ovog meseca';

  @override
  String get shellStatsMembers => 'Članovi';

  @override
  String get shellStatsNext14Days => 'narednih 14 dana';

  @override
  String get shellStatsNoneExpiring =>
      'Nijedna članarina ne ističe u naredne dve nedelje';

  @override
  String get shellStatsStaff => 'Osoblje';

  @override
  String get shellStatsUnpaidInvoices => 'Neplaćene fakture';

  @override
  String get shellTabClasses => 'Časovi';

  @override
  String get shellTabDiscover => 'Otkrij';

  @override
  String get shellTabFeed => 'Objave';

  @override
  String get shellTabGym => 'Teretana';

  @override
  String get shellTabHome => 'Početna';

  @override
  String get shellTabMembership => 'Članarina';

  @override
  String get shellTabProfile => 'Profil';

  @override
  String get shellTabSchedule => 'Raspored';

  @override
  String get shellTabUsers => 'Korisnici';

  @override
  String get shellThemeDark => 'Tamna';

  @override
  String get shellThemeLight => 'Svetla';

  @override
  String get shellThemeSystem => 'Sistemska';

  @override
  String shellTimeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pre $count dana',
      few: 'pre $count dana',
      one: 'pre $count dan',
    );
    return '$_temp0';
  }

  @override
  String shellTimeDaysShort(int count) {
    return '$count d';
  }

  @override
  String shellTimeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pre $count sati',
      few: 'pre $count sata',
      one: 'pre $count sat',
    );
    return '$_temp0';
  }

  @override
  String shellTimeHoursShort(int count) {
    return '$count h';
  }

  @override
  String shellTimeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pre $count minuta',
      few: 'pre $count minuta',
      one: 'pre $count minut',
    );
    return '$_temp0';
  }

  @override
  String shellTimeMinutesShort(int count) {
    return '$count min';
  }

  @override
  String get shellTimeNow => 'sada';

  @override
  String shellTypeToConfirm(String text) {
    return 'Ukucaj $text za potvrdu.';
  }

  @override
  String get shellUnitKilograms => 'Kilogrami';

  @override
  String get shellUnitPounds => 'Funte';

  @override
  String get shellUserSearchAdd => 'Dodaj';

  @override
  String shellUserSearchAddLabel(String name) {
    return 'Dodaj korisnika $name';
  }

  @override
  String get shellUserSearchAdding => 'Dodavanje';

  @override
  String get shellUserSearchHint => 'Pretraži po imenu ili korisničkom imenu';

  @override
  String socialActiveAgo(String when) {
    return 'Aktivan/na $when';
  }

  @override
  String get socialActiveNow => 'Aktivan/na sada';

  @override
  String get socialCamera => 'Kamera';

  @override
  String get socialFile => 'Fajl';

  @override
  String get socialFileTooLarge => 'Fajlovi mogu imati najviše 50 MB.';

  @override
  String get socialGallery => 'Fotografije i video';

  @override
  String get socialRecordVideo => 'Snimi video';

  @override
  String get socialRetry => 'Pokušaj ponovo';

  @override
  String get socialTakePhoto => 'Snimi fotografiju';

  @override
  String socialTyping(String name) {
    return '$name kuca…';
  }

  @override
  String get socialTypingSeveral => 'Više osoba kuca…';

  @override
  String get socialUploadFailed => 'Otpremanje nije uspelo. Pokušajte ponovo.';

  @override
  String storyActivityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pregleda',
      few: '$count pregleda',
      one: '1 pregled',
      zero: 'Aktivnost',
    );
    return '$_temp0';
  }

  @override
  String get storyAddTooltip => 'Dodaj u svoju priču';

  @override
  String get storyArchivedLabel => 'Arhivirano';

  @override
  String get storyClose => 'Zatvori';

  @override
  String get storyCloseFriends => 'Bliski prijatelji';

  @override
  String get storyComposerBackground => 'Boja pozadine';

  @override
  String get storyComposerCaptionHint => 'Dodaj opis…';

  @override
  String get storyComposerDiscard => 'Odbaci';

  @override
  String get storyComposerDiscardTitle => 'Odbaciti ovu priču?';

  @override
  String get storyComposerEdit => 'Uredi';

  @override
  String get storyComposerEmpty => 'Dodaj fotografiju, video ili tekst';

  @override
  String get storyComposerPickMedia => 'Fotografija ili video';

  @override
  String get storyComposerPosting => 'Deljenje…';

  @override
  String get storyComposerRemoveMedia => 'Ukloni fotografiju ili video';

  @override
  String get storyComposerShare => 'Podeli u priču';

  @override
  String get storyComposerTextHint => 'Napiši nešto…';

  @override
  String get storyComposerTitle => 'Nova priča';

  @override
  String get storyDelete => 'Obriši priču';

  @override
  String get storyDeleteConfirmBody =>
      'Biće uklonjena iz tvoje priče i iz arhive.';

  @override
  String get storyDeleteConfirmTitle => 'Obrisati ovu priču?';

  @override
  String get storyDeleted => 'Priča je obrisana';

  @override
  String get storyHighlightAction => 'Istakni';

  @override
  String get storyHighlightAddStories => 'Dodaj priče';

  @override
  String get storyHighlightAddTo => 'Dodaj u istaknuto';

  @override
  String storyHighlightAddedTo(String title) {
    return 'Dodato u $title';
  }

  @override
  String get storyHighlightCover => 'Naslovna';

  @override
  String get storyHighlightCoverHint => 'Dodirni priču da bude naslovna.';

  @override
  String storyHighlightCreated(String title) {
    return 'Istaknuto „$title” je napravljeno';
  }

  @override
  String get storyHighlightDelete => 'Obriši istaknuto';

  @override
  String get storyHighlightDeleteBody =>
      'Njegove priče ostaju u tvojoj arhivi.';

  @override
  String get storyHighlightDeleteTitle => 'Obrisati ovo istaknuto?';

  @override
  String get storyHighlightDeleted => 'Istaknuto je obrisano';

  @override
  String get storyHighlightEdit => 'Izmeni istaknuto';

  @override
  String get storyHighlightKeepStory => 'Zadrži u istaknutom';

  @override
  String get storyHighlightNameLabel => 'Naziv istaknutog';

  @override
  String get storyHighlightNeedsStory =>
      'Zadrži bar jednu priču ili obriši istaknuto';

  @override
  String get storyHighlightNew => 'Novo';

  @override
  String get storyHighlightNewTitle => 'Novo istaknuto';

  @override
  String get storyHighlightNext => 'Dalje';

  @override
  String get storyHighlightNoArchive =>
      'U arhivi još nema priča. Priče koje objaviš čuvaju se tamo posle 24 sata.';

  @override
  String get storyHighlightPickTitle => 'Izaberi priče';

  @override
  String get storyHighlightRemoveStory => 'Ukloni iz istaknutog';

  @override
  String get storyHighlightRename => 'Preimenuj istaknuto';

  @override
  String get storyHighlightSaved => 'Istaknuto je ažurirano';

  @override
  String get storyHighlightStories => 'Priče';

  @override
  String get storyLike => 'Sviđa mi se';

  @override
  String get storyLoadFailed => 'Nije moguće učitati priče';

  @override
  String get storyMore => 'Još';

  @override
  String get storyNew => 'Nova priča';

  @override
  String get storyNoViewers => 'Niko još nije pogledao ovu priču';

  @override
  String get storyPollAdd => 'Dodaj anketu';

  @override
  String get storyPollAddOption => 'Dodaj opciju';

  @override
  String get storyPollDone => 'Gotovo';

  @override
  String get storyPollEdit => 'Izmeni anketu';

  @override
  String get storyPollEditorTitle => 'Anketa';

  @override
  String storyPollOptionLabel(int number) {
    return 'Opcija $number';
  }

  @override
  String get storyPollQuestionHint => 'Postavi pitanje (opciono)';

  @override
  String get storyPollRemove => 'Ukloni anketu';

  @override
  String get storyPollRemoveOption => 'Ukloni opciju';

  @override
  String storyPollVotedFor(String option) {
    return 'Glasao/la: $option';
  }

  @override
  String storyPollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count glasova',
      few: '$count glasa',
      one: '1 glas',
      zero: 'Još nema glasova',
    );
    return '$_temp0';
  }

  @override
  String get storyPosted => 'Dodato u tvoju priču';

  @override
  String get storyQuickReactions => 'Brze reakcije';

  @override
  String get storyReactionSent => 'Reakcija je poslata';

  @override
  String get storyReplySent => 'Odgovor je poslat';

  @override
  String get storySend => 'Pošalji';

  @override
  String get storySendMessageHint => 'Pošalji poruku';

  @override
  String get storySendTo => 'Pošalji…';

  @override
  String storyTraySeen(String name) {
    return 'Priča korisnika $name';
  }

  @override
  String storyTrayUnseen(String name) {
    return 'Priča korisnika $name, nije pogledana';
  }

  @override
  String get storyUnavailable => 'Ova priča više nije dostupna';

  @override
  String get storyUnlike => 'Ne sviđa mi se više';

  @override
  String storyViewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pregleda',
      few: '$count pregleda',
      one: '1 pregled',
      zero: 'Još nema pregleda',
    );
    return '$_temp0';
  }

  @override
  String get storyYourStory => 'Tvoja priča';

  @override
  String get streakAtRiskTitle => 'Tvoj niz je u opasnosti';

  @override
  String streakAtRiskToday(String name) {
    return '$name je planiran za danas.';
  }

  @override
  String streakAtRiskWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count treninga ove nedelje ga održava.',
      few: 'Još $count treninga ove nedelje ga održavaju.',
      one: 'Još $count trening ove nedelje ga održava.',
    );
    return '$_temp0';
  }

  @override
  String streakAtRiskYesterday(String name) {
    return 'Jučerašnji $name još nije upisan. Imaš vremena do ponoći.';
  }

  @override
  String streakBadgeAt(int count) {
    return '$count zaredom';
  }

  @override
  String get streakBadges => 'Bedževi';

  @override
  String streakBest(int count) {
    return 'Najbolji: $count';
  }

  @override
  String streakEventBroken(int streak) {
    return 'Niz od $streak treninga je prekinut';
  }

  @override
  String get streakEventFreezeEarned =>
      'Savršena nedelja, dobijeno zamrzavanje';

  @override
  String streakEventFreezeUsed(int streak) {
    return 'Zamrzavanje je sačuvalo tvoj niz od $streak treninga';
  }

  @override
  String streakEventTier(String tier, int streak) {
    return 'Osvojen bedž $tier ($streak zaredom)';
  }

  @override
  String streakFreezes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zamrzavanja',
      few: '$count zamrzavanja',
      one: '$count zamrzavanje',
      zero: 'Nema zamrzavanja',
    );
    return '$_temp0';
  }

  @override
  String streakFreezesHelp(int max) {
    return 'Zamrzavanje čuva tvoj niz kada propustiš trening. Dobijaš jedno za svaku savršenu nedelju (najviše $max).';
  }

  @override
  String get streakGymBoards => 'Tabele teretana';

  @override
  String get streakHistory => 'Istorija';

  @override
  String get streakLoadFailed => 'Nije moguće učitati tvoj niz.';

  @override
  String get streakMuteDescription =>
      'Podsetnici kada je niz u opasnosti, zamrzavanja, novi bedževi';

  @override
  String get streakMuteLabel => 'Niz treninga';

  @override
  String streakNextBadge(String tier) {
    return 'Sledeće: $tier';
  }

  @override
  String get streakNone => 'Još nemaš niz. Upiši trening i započni ga!';

  @override
  String get streakPlannedWorkout => 'trening';

  @override
  String get streakProfileBadges => 'Bedževi niza';

  @override
  String get streakProgressHintNone => 'Upiši trening da započneš';

  @override
  String get streakProgressHintOk => 'Na dobrom si putu ove nedelje';

  @override
  String get streakProgressHintRisk => 'Treniraj danas da ga održiš';

  @override
  String get streakProgressTile => 'Niz treninga';

  @override
  String streakRankAt(int rank, String gym) {
    return '#$rank u $gym';
  }

  @override
  String streakRankOf(int rank, int total) {
    return '#$rank od $total';
  }

  @override
  String get streakRuleBadges =>
      'Bedževi: Bronza 10, Srebro 50, Zlato 100, Rubin 200, Smaragd 365, Safir 500, Dijamant 1000. Avatar prikazuje trenutni bedž; svi osvojeni bedževi ostaju na profilu.';

  @override
  String get streakRuleCount =>
      'Niz broji završene treninge sa bar jednom upisanom serijom, a ne dane.';

  @override
  String get streakRuleFreezes =>
      'Sačuvano zamrzavanje se koristi automatski umesto da izgubiš niz.';

  @override
  String get streakRuleLate =>
      'Zaboravio si da upišeš? Imaš vremena do kraja sledećeg dana.';

  @override
  String get streakRulePlanned =>
      'Planirani treninzi moraju biti odrađeni tog dana. Preskakanje ili propuštanje prekida niz.';

  @override
  String get streakRuleTarget =>
      'U nedeljama bez plana, ispuni nedeljni cilj. Nedelja u kojoj počinješ se računa srazmerno.';

  @override
  String get streakRulesTitle => 'Kako nizovi funkcionišu';

  @override
  String get streakSettingsTitle => 'Podešavanja niza';

  @override
  String get streakShowOnBoards => 'Prikaži me na tabelama teretane';

  @override
  String get streakShowOnBoardsHelp =>
      'Članovi tvojih teretana vide tvoj niz i plasman.';

  @override
  String streakSkipBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Preskakanje troši jedno od tvojih $count zamrzavanja da sačuva niz.',
      one: 'Preskakanje troši tvoje zamrzavanje da sačuva niz.',
      zero: 'Preskakanje planiranog treninga prekida tvoj niz.',
    );
    return '$_temp0';
  }

  @override
  String get streakSkipConfirm => 'Ipak preskoči';

  @override
  String get streakSkipTitle => 'Preskočiti ovaj trening?';

  @override
  String get streakTargetHelp =>
      'U nedeljama bez planiranih treninga, ovoliko treninga održava tvoj niz.';

  @override
  String get streakTargetLabel => 'Nedeljni cilj';

  @override
  String get streakTargetLess => 'Manje';

  @override
  String get streakTargetMore => 'Više';

  @override
  String streakTargetValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga nedeljno',
      few: '$count treninga nedeljno',
      one: '$count trening nedeljno',
    );
    return '$_temp0';
  }

  @override
  String get streakThisWeek => 'Ove nedelje';

  @override
  String get streakTierBronze => 'Bronza';

  @override
  String get streakTierDiamond => 'Dijamant';

  @override
  String get streakTierEmerald => 'Smaragd';

  @override
  String get streakTierGold => 'Zlato';

  @override
  String get streakTierRuby => 'Rubin';

  @override
  String get streakTierSapphire => 'Safir';

  @override
  String get streakTierSilver => 'Srebro';

  @override
  String get streakTitle => 'Niz treninga';

  @override
  String streakToGo(int count, int at) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count treninga do $at',
      few: 'Još $count treninga do $at',
      one: 'Još $count trening do $at',
    );
    return '$_temp0';
  }

  @override
  String get streakWeekPlannedDone =>
      'Svi planirani treninzi su odrađeni. Savršena nedelja!';

  @override
  String streakWeekPlannedLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ostalo je $count planiranih treninga',
      few: 'Ostala su $count planirana treninga',
      one: 'Ostao je $count planirani trening',
    );
    return '$_temp0';
  }

  @override
  String streakWeekTargetDone(int done) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done treninga, cilj ispunjen',
      few: '$done treninga, cilj ispunjen',
      one: '$done trening, cilj ispunjen',
    );
    return '$_temp0';
  }

  @override
  String streakWeekTargetLeft(int done, int required) {
    return '$done od $required treninga';
  }

  @override
  String streakWorkoutsInARow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'treninga zaredom',
      few: 'treninga zaredom',
      one: 'trening zaredom',
    );
    return '$_temp0';
  }

  @override
  String get tagsDone => 'Gotovo';

  @override
  String get tagsDragHint =>
      'Prevuci ime da ga pomeriš, dodirni fotografiju da označiš još nekog';

  @override
  String get tagsKindGym => 'Teretana';

  @override
  String get tagsKindProduct => 'Proizvod';

  @override
  String get tagsKindShop => 'Prodavnica';

  @override
  String tagsLimit(int count) {
    return 'Najviše $count osoba po fotografiji';
  }

  @override
  String get tagsNoPeople => 'Nema pronađenih osoba';

  @override
  String get tagsNoTagged => 'Još nema objava sa oznakama';

  @override
  String get tagsNoTaggedMe =>
      'Kada te neko označi na fotografiji ili te pomene, objave će se pojaviti ovde.';

  @override
  String tagsOpenFailed(String name) {
    return 'Nije moguće otvoriti $name';
  }

  @override
  String get tagsRemoveMe => 'Ukloni me iz ove objave';

  @override
  String get tagsRemoveMeBody =>
      'Više nećeš biti označen na fotografijama ove objave i ona se neće prikazivati na kartici Označeno na tvom profilu.';

  @override
  String get tagsRemoveMeTitle => 'Da li želiš da se ukloniš?';

  @override
  String tagsRemovePerson(String name) {
    return 'Ukloni $name';
  }

  @override
  String get tagsRemovedMe => 'Uklonjen si iz ove objave';

  @override
  String get tagsSaved => 'Oznake su ažurirane';

  @override
  String get tagsSearchPeople => 'Pretraži ljude';

  @override
  String get tagsTabTagged => 'Označeno';

  @override
  String tagsTaggedPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Označeno $count osoba',
      few: 'Označene $count osobe',
      one: 'Označena 1 osoba',
    );
    return '$_temp0';
  }

  @override
  String get tagsTapToTag => 'Dodirni fotografiju da označiš ljude';

  @override
  String get tagsTitle => 'Označi ljude';

  @override
  String tagsTitleOf(int index, int count) {
    return 'Označi ljude · $index/$count';
  }

  @override
  String get todayAllDone => 'Sve je gotovo za danas';

  @override
  String get todayAllDoneHint =>
      'Odlično. Odmori se ili ubaci još jedan trening.';

  @override
  String get todayCalories => 'Kalorije';

  @override
  String get todayCarbShort => 'U';

  @override
  String todayClassWith(String trainer) {
    return 'sa $trainer';
  }

  @override
  String get todayEntryDone => 'Gotovo';

  @override
  String get todayEntrySkipped => 'Preskočeno';

  @override
  String get todayFatShort => 'M';

  @override
  String get todayFreeDay => 'Slobodan dan';

  @override
  String get todayFreeDayHint =>
      'Danas ništa nije planirano. Ipak ti se vežba?';

  @override
  String todayGreetingAfternoon(String name) {
    return 'Dobar dan, $name';
  }

  @override
  String todayGreetingEvening(String name) {
    return 'Dobro veče, $name';
  }

  @override
  String todayGreetingMorning(String name) {
    return 'Dobro jutro, $name';
  }

  @override
  String get todayKcalLogged => 'kcal upisano';

  @override
  String todayKcalOf(int target) {
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return 'od $targetString kcal';
  }

  @override
  String todayKcalSemantics(int eaten) {
    return 'Kalorije danas: $eaten kcal';
  }

  @override
  String todayKcalTargetSemantics(int eaten, int target) {
    return 'Kalorije danas: $eaten od $target kcal';
  }

  @override
  String get todayNextClass => 'Sledeći čas';

  @override
  String get todayOpenDiary => 'Otvori dnevnik ishrane';

  @override
  String get todayProteinShort => 'P';

  @override
  String get todayShortcuts => 'Prečice';

  @override
  String get todayStartAnother => 'Započni još jedan';

  @override
  String get todayStartAnyway => 'Ipak započni trening';

  @override
  String todayStartFailed(String error) {
    return 'Trening nije započet: $error';
  }

  @override
  String get todayStartWorkout => 'Započni trening';

  @override
  String get todayTomorrow => 'Sutra';

  @override
  String get todayTraining => 'Današnji trening';

  @override
  String get todayWaitlisted => 'Lista čekanja';

  @override
  String get todayWeight => 'Težina';

  @override
  String todayWeightChange(String change) {
    return '$change za 30 dana';
  }

  @override
  String get todayWeightOne => 'Tvoje prvo merenje';

  @override
  String get todayWeightSteady => 'Stabilna poslednjih 30 dana';

  @override
  String get todayWeightTrend => 'Kretanje težine u poslednjih 30 dana';

  @override
  String get todayWorkoutFallback => 'Trening';

  @override
  String todayWorkoutWhen(String time, int minutes) {
    return '$time · $minutes min';
  }

  @override
  String get trainerClassesPickerCustomer => 'Klijent';

  @override
  String get trainerClassesPickerCustomerPending => 'Poziv na čekanju';

  @override
  String get trainerClassesPickerEmpty =>
      'Nema nikoga. Možeš da dodaš svoje pratioce, članove teretana u kojima treniraš i svoje klijente.';

  @override
  String get trainerClassesPickerFollower => 'Prati te';

  @override
  String get trainerClassesPickerMember => 'Član';

  @override
  String get trainerClassesPickerSearch =>
      'Pretraži po imenu ili korisničkom imenu';

  @override
  String get trainerClassesTabCalendar => 'Kalendar';

  @override
  String get trainerClassesTabClasses => 'Časovi';

  @override
  String get trainerClassesTabCustomers => 'Klijenti';

  @override
  String get trainingAssignAction => 'Dodeli';

  @override
  String trainingAssignAssignedOn(String date) {
    return 'Dodeljeno $date';
  }

  @override
  String get trainingAssignClearDates => 'Obriši datume';

  @override
  String trainingAssignConfirm(String routine, String name) {
    return 'Dodeliti program „$routine“ članu $name?';
  }

  @override
  String trainingAssignConfirmSelf(String routine) {
    return 'Dodeliti program „$routine“ sebi?';
  }

  @override
  String get trainingAssignDialogTitle => 'Dodeli program';

  @override
  String trainingAssignDone(String routine, String name) {
    return 'Program „$routine“ je dodeljen članu $name';
  }

  @override
  String trainingAssignDoneSelf(String routine) {
    return 'Program „$routine“ je dodeljen tebi';
  }

  @override
  String get trainingAssignEnd => 'Kraj';

  @override
  String trainingAssignEnds(String date) {
    return 'Završava se $date';
  }

  @override
  String get trainingAssignNoRoutines => 'Nema pronađenih programa';

  @override
  String get trainingAssignNoteHint =>
      'npr. Fokus na tehniku, 3 treninga nedeljno';

  @override
  String get trainingAssignNoteLabel => 'Napomena (opciono)';

  @override
  String trainingAssignPickerTitle(String routine) {
    return 'Kome dodeliti „$routine“?';
  }

  @override
  String get trainingAssignRemoveAction => 'Ukloni';

  @override
  String trainingAssignRemoveBody(String routine) {
    return 'Program „$routine“ više neće biti dodeljen.';
  }

  @override
  String trainingAssignRemoveBodyUser(String routine, String name) {
    return 'Program „$routine“ više neće biti dodeljen članu $name.';
  }

  @override
  String get trainingAssignRemoveTitle => 'Ukloniti dodelu?';

  @override
  String get trainingAssignRemoveTooltip => 'Ukloni dodelu';

  @override
  String get trainingAssignSearchRoutinesHint => 'Pretraži programe…';

  @override
  String get trainingAssignStart => 'Početak';

  @override
  String trainingAssignStarts(String date) {
    return 'Počinje $date';
  }

  @override
  String get trainingBookingAttended => 'Prisustvovao/la';

  @override
  String get trainingBookingBooked => 'Rezervisano';

  @override
  String get trainingBookingCancelled => 'Otkazano';

  @override
  String get trainingBookingNoShow => 'Nije došao/la';

  @override
  String get trainingBookingWaitlisted => 'Na listi čekanja';

  @override
  String get trainingChartDefaultSeries => 'Napredak';

  @override
  String get trainingChartNoData => 'Nema podataka za ovaj period';

  @override
  String trainingChartSummary(String series, String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tačaka',
      few: '$count tačke',
      one: '$count tačka',
    );
    return 'Grafikon: $series, $_temp0, poslednja vrednost $value';
  }

  @override
  String get trainingClassAbout => 'O času';

  @override
  String get trainingClassAdd => 'Dodaj';

  @override
  String get trainingClassAddPeople => 'Dodaj osobe';

  @override
  String get trainingClassAddPeopleEmpty =>
      'Nema nikoga. Osoba mora biti član ove teretane ili da te prati.';

  @override
  String get trainingClassAddPeopleHint =>
      'Članovi ove teretane i osobe koje te prate.';

  @override
  String get trainingClassAddPeopleSearch =>
      'Pretraži po imenu ili korisničkom imenu';

  @override
  String trainingClassAddedPerson(String name) {
    return 'Dodato: $name';
  }

  @override
  String trainingClassAddedToWaitlist(String name) {
    return 'Na listi čekanja: $name';
  }

  @override
  String get trainingClassApplyToSeries => 'Primeni na ovaj i buduće časove';

  @override
  String get trainingClassApplyToSeriesOff => 'Menja se samo ovaj čas';

  @override
  String get trainingClassApplyToSeriesOn =>
      'Izmene važe za sve kasnije časove u ovoj nedeljnoj seriji';

  @override
  String trainingClassAttendedOf(int attended, int total) {
    return 'Prisutno $attended/$total';
  }

  @override
  String get trainingClassAttendedUndo =>
      'Prisustvovao/la (dodirni da poništiš)';

  @override
  String get trainingClassBook => 'Rezerviši';

  @override
  String trainingClassBookedAt(String when) {
    return 'Rezervisano $when';
  }

  @override
  String trainingClassBookedFor(String title) {
    return 'Rezervisao/la si mesto na času $title';
  }

  @override
  String trainingClassBookedOf(int booked, int capacity) {
    return 'Rezervisano $booked/$capacity';
  }

  @override
  String get trainingClassBookingCancelled => 'Rezervacija je otkazana';

  @override
  String get trainingClassCancelBooking => 'Otkaži rezervaciju';

  @override
  String trainingClassCancelBookingMessage(String title) {
    return 'Tvoje mesto na času $title dobiće sledeća osoba sa liste čekanja.';
  }

  @override
  String get trainingClassCancelBookingQuestion => 'Otkazati rezervaciju?';

  @override
  String get trainingClassCancelClass => 'Otkaži čas';

  @override
  String trainingClassCancelNotifyPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count osoba sa rezervacijom ili na listi čekanja biće obavešteno.',
      few: '$count osobe sa rezervacijom ili na listi čekanja biće obaveštene.',
      one: '$count osoba sa rezervacijom ili na listi čekanja biće obaveštena.',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassCancelQuestion => 'Otkazati čas?';

  @override
  String get trainingClassCancelThisAndFuture =>
      'Otkaži ovaj i sve buduće časove';

  @override
  String get trainingClassCancelThisOnly => 'Otkaži samo ovaj čas';

  @override
  String get trainingClassCancelled => 'Otkazano';

  @override
  String get trainingClassCapacity => 'Popunjenost';

  @override
  String trainingClassCapacityBelowBooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Već je rezervisalo $count osoba',
      few: 'Već su rezervisale $count osobe',
      one: 'Već je rezervisala $count osoba',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassCapacityHelper => 'Ostali idu na listu čekanja';

  @override
  String get trainingClassCapacityMax => 'To je mnogo ljudi — najviše 500';

  @override
  String get trainingClassCapacityMin => 'Unesi najmanje 1';

  @override
  String get trainingClassClassCancelled => 'Čas je otkazan';

  @override
  String get trainingClassClasses => 'Grupni treninzi';

  @override
  String get trainingClassClassesCancelled => 'Časovi su otkazani';

  @override
  String trainingClassCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count časova',
      few: '$count časa',
      one: '$count čas',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassCreate => 'Napravi čas';

  @override
  String get trainingClassCreateOne => 'Napravi čas';

  @override
  String get trainingClassCreated => 'Čas je napravljen';

  @override
  String get trainingClassCurrentTrainer => 'Trenutni trener';

  @override
  String get trainingClassDescriptionOptional => 'Opis (opciono)';

  @override
  String get trainingClassDuration => 'Trajanje';

  @override
  String get trainingClassEdit => 'Izmeni čas';

  @override
  String get trainingClassEnded => 'Ovaj čas je završen.';

  @override
  String trainingClassEndsAt(String time) {
    return 'Završava se u $time';
  }

  @override
  String get trainingClassFull => 'Popunjeno';

  @override
  String trainingClassFullWaiting(int count) {
    return 'Popunjeno · $count čeka';
  }

  @override
  String get trainingClassGym => 'Teretana';

  @override
  String get trainingClassInProgress => 'Ovaj čas je u toku.';

  @override
  String get trainingClassJoinWaitlist => 'Na listu čekanja';

  @override
  String get trainingClassKeep => 'Zadrži';

  @override
  String get trainingClassKeepClass => 'Zadrži čas';

  @override
  String get trainingClassLeaveWaitlist => 'Napusti listu čekanja';

  @override
  String trainingClassLeaveWaitlistMessage(String title) {
    return 'Izgubićeš svoje mesto na listi čekanja za $title.';
  }

  @override
  String get trainingClassLeaveWaitlistQuestion => 'Napustiti listu čekanja?';

  @override
  String get trainingClassLocationHint => 'npr. Sala A';

  @override
  String get trainingClassLocationOptional => 'Lokacija (opciono)';

  @override
  String get trainingClassMarkAttended => 'Označi prisustvo';

  @override
  String get trainingClassMarkNoShow => 'Označi da nije došao/la';

  @override
  String get trainingClassMember => 'Član';

  @override
  String get trainingClassMore => 'Još';

  @override
  String get trainingClassMyClasses => 'Moji časovi';

  @override
  String trainingClassNameYou(String name) {
    return '$name (ti)';
  }

  @override
  String get trainingClassNew => 'Novi čas';

  @override
  String get trainingClassNoBookingsYet => 'Još niko nije rezervisao';

  @override
  String get trainingClassNoGyms => 'Nema teretana za zakazivanje';

  @override
  String get trainingClassNoGymsMessage =>
      'Časove možeš da praviš u teretanama u kojima si trener, zaposleni ili vlasnik.';

  @override
  String get trainingClassNoPast => 'Nema prošlih časova';

  @override
  String trainingClassNoPastMessage(int days) {
    return 'Ovde se prikazuju časovi koje si držao/la u poslednjih $days dana.';
  }

  @override
  String get trainingClassNoShowUndo => 'Nije došao/la (dodirni da poništiš)';

  @override
  String get trainingClassNoTrainer => 'Bez trenera';

  @override
  String get trainingClassNoUpcoming => 'Nema predstojećih časova';

  @override
  String get trainingClassNoUpcomingMessage =>
      'Zakaži jednokratni čas ili nedeljnu seriju i članovi će moći da rezervišu.';

  @override
  String get trainingClassNobodyBooked => 'Još niko nije rezervisao.';

  @override
  String get trainingClassNoneThisWeek => 'Nema časova ove nedelje';

  @override
  String get trainingClassNoneThisWeekCreate =>
      'Napravi čas ili nedeljnu seriju časova koje članovi mogu da rezervišu.';

  @override
  String get trainingClassNoneThisWeekMessage =>
      'Za ovu nedelju još ništa nije zakazano.';

  @override
  String get trainingClassNotSignedIn => 'Nisi prijavljen/a';

  @override
  String get trainingClassNotifyOnChange =>
      'Oni koji su rezervisali biće obavešteni ako se promeni vreme ili lokacija.';

  @override
  String get trainingClassOneOff => 'Jednokratni čas';

  @override
  String get trainingClassPast => 'Prošli';

  @override
  String get trainingClassPersonFollower => 'Prati te';

  @override
  String get trainingClassPersonMember => 'Član';

  @override
  String get trainingClassRemove => 'Ukloni';

  @override
  String get trainingClassRemoveBookedMessage =>
      'Mesto će dobiti sledeća osoba sa liste čekanja.';

  @override
  String get trainingClassRemoveFromClass => 'Ukloni sa časa';

  @override
  String trainingClassRemoveQuestion(String name) {
    return 'Ukloniti: $name?';
  }

  @override
  String get trainingClassRemoveWaitlistMessage =>
      'Biće uklonjen/a sa liste čekanja.';

  @override
  String trainingClassRepeatSummary(String weekday, int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks nedelja',
      few: '$weeks nedelje',
      one: '$weeks nedelje',
    );
    return 'Svake nedelje ($weekday) tokom $_temp0';
  }

  @override
  String get trainingClassRepeatWeekly => 'Ponavljaj svake nedelje';

  @override
  String get trainingClassRoster => 'Spisak polaznika';

  @override
  String get trainingClassSaveChanges => 'Sačuvaj izmene';

  @override
  String get trainingClassSpots => 'Mesta';

  @override
  String trainingClassSpotsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count mesta',
      few: 'Još $count mesta',
      one: 'Još $count mesto',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassStartInFuture => 'Izaberi vreme početka u budućnosti';

  @override
  String get trainingClassTitle => 'Čas';

  @override
  String get trainingClassTitleHint => 'npr. Jutarnji HIIT';

  @override
  String get trainingClassTitleLabel => 'Naziv';

  @override
  String get trainingClassTitleRequired => 'Unesi naziv časa';

  @override
  String get trainingClassUpcoming => 'Predstojeći';

  @override
  String trainingClassUpcomingCount(int count) {
    return 'Predstojeći ($count)';
  }

  @override
  String get trainingClassUpdated => 'Čas je izmenjen';

  @override
  String trainingClassWaitlistCount(int count) {
    return 'Lista čekanja ($count)';
  }

  @override
  String trainingClassWaitlistJoined(int position) {
    return 'Čas je popunjen. Ti si #$position na listi čekanja.';
  }

  @override
  String get trainingClassWaitlistJoinedNoPosition =>
      'Čas je popunjen. Na listi čekanja si.';

  @override
  String trainingClassWaitlistPosition(int position) {
    return '#$position na listi čekanja';
  }

  @override
  String trainingClassWaitlistedPosition(int position) {
    return 'Lista čekanja #$position';
  }

  @override
  String get trainingClassWasCancelled => 'Ovaj čas je otkazan';

  @override
  String get trainingClassWeekly => 'Nedeljni čas';

  @override
  String trainingClassWeeklyCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Napravljeno je $count nedeljnih časova',
      few: 'Napravljena su $count nedeljna časa',
      one: 'Napravljen je $count nedeljni čas',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassWeeklySeries => 'Deo nedeljne serije časova';

  @override
  String get trainingClassWeeks => 'Nedelje';

  @override
  String trainingClassWeeksValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nedelja',
      few: '$count nedelje',
      one: '$count nedelja',
    );
    return '$_temp0';
  }

  @override
  String get trainingClassWhen => 'Kada';

  @override
  String get trainingClassYou => 'Ti';

  @override
  String get trainingCoachChooseMember => 'Izaberi člana';

  @override
  String get trainingCoachMyself => 'Ja';

  @override
  String get trainingCoachNoMatches => 'Nijedan član ne odgovara pretrazi';

  @override
  String get trainingCoachNoMembers =>
      'Još nemaš članove koje treniraš. Ovde se prikazuju članovi teretana u kojima radiš ili treniraš.';

  @override
  String get trainingCoachNotSignedIn => 'Nisi prijavljen';

  @override
  String get trainingCoachSearchHint => 'Pretraži članove…';

  @override
  String get trainingCoachYou => 'ti';

  @override
  String trainingDropCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dropova',
      few: '$count dropa',
      one: '$count drop',
    );
    return '$_temp0';
  }

  @override
  String get trainingExerciseAddPhoto => 'Dodaj fotografiju vežbe';

  @override
  String get trainingExerciseAllMuscles => 'Svi mišići';

  @override
  String trainingExerciseAlternating(String name) {
    return '$name (naizmenično)';
  }

  @override
  String get trainingExerciseClearFilter => 'Ukloni filter';

  @override
  String get trainingExerciseDeleteTitle => 'Obrisati vežbu?';

  @override
  String get trainingExerciseDone => 'Gotovo';

  @override
  String get trainingExerciseEditTitle => 'Izmeni vežbu';

  @override
  String get trainingExerciseFallbackName => 'Vežba';

  @override
  String trainingExerciseFilterActiveTooltip(String muscle) {
    return 'Filtriraj po mišiću (trenutno: $muscle)';
  }

  @override
  String get trainingExerciseFilterTitle => 'Filtriraj po mišiću';

  @override
  String get trainingExerciseFilterTooltip => 'Filtriraj po mišiću';

  @override
  String get trainingExerciseMyPrivate => 'Moje privatne';

  @override
  String get trainingExerciseNameLabel => 'Naziv vežbe *';

  @override
  String get trainingExerciseNewTitle => 'Nova vežba';

  @override
  String get trainingExerciseNoPrivate => 'Nemaš privatnih vežbi';

  @override
  String get trainingExerciseNoneFound => 'Nema pronađenih vežbi';

  @override
  String trainingExercisePhoto(String name) {
    return 'Fotografija: $name';
  }

  @override
  String get trainingExercisePrimaryMuscles => 'Primarni mišići';

  @override
  String get trainingExerciseSearchHint => 'Pretraži vežbe…';

  @override
  String get trainingExerciseSecondaryMuscles => 'Sekundarni mišići';

  @override
  String get trainingExerciseTapToSelect => 'Dodirni za izbor';

  @override
  String get trainingExerciseTargetMuscles => 'Ciljni mišići';

  @override
  String get trainingExerciseTitle => 'Vežbe';

  @override
  String get trainingExerciseVideo => 'Video';

  @override
  String get trainingExerciseVideoUrl => 'Link do videa';

  @override
  String get trainingLogBodyweightHint => 'Prazno = telesna težina';

  @override
  String get trainingLogChooseExercise => 'Dodirni da izabereš vežbu';

  @override
  String trainingLogCouldNotLogSet(String error) {
    return 'Serija nije zabeležena: $error';
  }

  @override
  String get trainingLogCouldNotStart => 'Pokretanje nije uspelo';

  @override
  String get trainingLogDiscard => 'Odbaci';

  @override
  String trainingLogElapsed(String time) {
    return 'Proteklo vreme $time';
  }

  @override
  String get trainingLogEnterReps => 'Unesi broj ponavljanja';

  @override
  String trainingLogEstimated1rm(String weight) {
    return 'Procenjeni 1RM ≈ $weight';
  }

  @override
  String get trainingLogExercise => 'Vežba';

  @override
  String get trainingLogFinish => 'Završi';

  @override
  String get trainingLogFinishMessage =>
      'Ovim se beleži vreme završetka treninga.';

  @override
  String trainingLogFinishMessageClient(String name) {
    return 'Ovim se beleži vreme završetka treninga za $name.';
  }

  @override
  String get trainingLogFinishMessageOffline =>
      'Ovim se beleži vreme završetka treninga. Serije sačuvane oflajn sinhronizovaće se kad ponovo budeš onlajn.';

  @override
  String get trainingLogFinishTitle => 'Završiti trening?';

  @override
  String get trainingLogFirstSetHint => 'Dodirni dole da zabeležiš prvu seriju';

  @override
  String get trainingLogKeepGoing => 'Nastavi';

  @override
  String get trainingLogLeave => 'Napusti';

  @override
  String get trainingLogLeaveMessage =>
      'Ostaje u toku sa upisanim serijama. Nastavi ga iz Treninga kad god želiš ili ga odbaci.';

  @override
  String get trainingLogLeaveMessageEmpty =>
      'Još ništa nije upisano. Ostavi ga otvorenog da nastaviš kasnije iz Treninga ili ga odbaci.';

  @override
  String get trainingLogLeaveTitle => 'Napustiti ovaj trening?';

  @override
  String get trainingLogLog => 'Zabeleži';

  @override
  String get trainingLogLogASet => 'Zabeleži seriju';

  @override
  String get trainingLogLogSet => 'Zabeleži seriju';

  @override
  String get trainingLogLogged => 'Zabeleženo';

  @override
  String trainingLogNewPr(String exercise) {
    return 'Novi PR! $exercise';
  }

  @override
  String get trainingLogNewPrShort => 'Novi PR';

  @override
  String trainingLogNewPrWithE1rm(String exercise, String weight) {
    return 'Novi PR! $exercise — e1RM $weight';
  }

  @override
  String get trainingLogOfflineSaved =>
      'Sačuvano oflajn — sinhronizovaće se kad ponovo budeš onlajn';

  @override
  String get trainingLogPending => 'Na čekanju';

  @override
  String get trainingLogPendingSync => 'Čeka sinhronizaciju';

  @override
  String get trainingLogPickExercise => 'Prvo izaberi vežbu';

  @override
  String get trainingLogPlateTooltip => 'Kalkulator tegova i zagrevanje';

  @override
  String get trainingLogRepType => 'Tip ponavljanja';

  @override
  String get trainingLogSavedOfflineTooltip =>
      'Sačuvano oflajn — biće sinhronizovano';

  @override
  String trainingLogSetHeader(int number, String type) {
    return 'Serija $number · $type';
  }

  @override
  String trainingLogSetHeaderWithRest(int number, String type, String rest) {
    return 'Serija $number · $type · odmor $rest';
  }

  @override
  String get trainingLogStartRest => 'Pokreni tajmer odmora';

  @override
  String get trainingLogStarting => 'Pokrećem trening…';

  @override
  String get trainingLogWeight => 'Težina';

  @override
  String get trainingMeasureAdd => 'Dodaj';

  @override
  String get trainingMeasureBodyFatOptional => 'Procenat masti (opciono)';

  @override
  String trainingMeasureBodyFatValue(String value) {
    return '$value % masti';
  }

  @override
  String get trainingMeasureBodyWeight => 'Telesna težina';

  @override
  String trainingMeasureChangeSince(String change, String date) {
    return '$change od $date';
  }

  @override
  String trainingMeasureDateLabel(String date) {
    return 'Datum: $date';
  }

  @override
  String trainingMeasureDeleteMessage(String date) {
    return 'Unos od $date biće uklonjen.';
  }

  @override
  String get trainingMeasureDeleteTitle => 'Obrisati merenje?';

  @override
  String get trainingMeasureDeleteTooltip => 'Obriši merenje';

  @override
  String get trainingMeasureEditTitle => 'Izmeni merenje';

  @override
  String get trainingMeasureEmptyMessageOther => 'Još ništa nije zabeleženo.';

  @override
  String get trainingMeasureEmptyMessageOwn =>
      'Redovno beleži telesnu težinu da bi ovde video/la trend.';

  @override
  String get trainingMeasureEmptyTitle => 'Još nema merenja';

  @override
  String get trainingMeasureInvalidNumbers => 'Unesi ispravne brojeve';

  @override
  String get trainingMeasureLogAction => 'Zabeleži merenje';

  @override
  String get trainingMeasureLogHeading => 'Dnevnik';

  @override
  String get trainingMeasureNeedValue => 'Unesi težinu ili procenat masti';

  @override
  String get trainingMeasureNoteOptional => 'Beleška (opciono)';

  @override
  String get trainingMemberAssign => 'Dodeli';

  @override
  String get trainingMemberAssignMealPlan => 'Dodeli plan ishrane';

  @override
  String get trainingMemberAssignRoutine => 'Dodeli program';

  @override
  String trainingMemberAssignedBy(String name) {
    return 'Dodelio/la: $name';
  }

  @override
  String get trainingMemberAssignedByAnotherCoach => 'Dodelio drugi trener';

  @override
  String get trainingMemberAssignedByYou => 'Dodelio/la si ti';

  @override
  String get trainingMemberFoodDiary => 'Dnevnik ishrane';

  @override
  String get trainingMemberFoodDiarySubtitle => 'Obroci i makroi';

  @override
  String get trainingMemberMealPlans => 'Planovi ishrane';

  @override
  String get trainingMemberNoMealPlans => 'Nema dodeljenih planova ishrane';

  @override
  String get trainingMemberNoRoutines => 'Nema dodeljenih programa';

  @override
  String get trainingMemberNoSessions => 'Još nema zabeleženih treninga';

  @override
  String get trainingMemberProgramWorkout => 'Trening iz programa';

  @override
  String get trainingMemberProgressSubtitle =>
      'Rekordi, volumen, telesna težina';

  @override
  String get trainingMemberRecentSessions => 'Nedavni treninzi';

  @override
  String get trainingMemberRemove => 'Ukloni';

  @override
  String trainingMemberRemoveAssignmentMessage(String plan, String member) {
    return '„$plan“ više neće biti dodeljen korisniku $member.';
  }

  @override
  String get trainingMemberRemoveAssignmentTitle => 'Ukloniti dodelu?';

  @override
  String get trainingMemberRoutines => 'Programi';

  @override
  String get trainingMemberSelfAssigned => 'Samostalno dodeljeno';

  @override
  String get trainingMuscleAbsLower => 'Donji trbušnjaci';

  @override
  String get trainingMuscleAbsObliques => 'Kosi trbušnjaci';

  @override
  String get trainingMuscleAbsUpper => 'Gornji trbušnjaci';

  @override
  String get trainingMuscleBackAll => 'Leđa';

  @override
  String get trainingMuscleBackLats => 'Latisimus';

  @override
  String get trainingMuscleBackLower => 'Donja leđa';

  @override
  String get trainingMuscleBackMid => 'Srednja leđa';

  @override
  String get trainingMuscleBackRhomboids => 'Romboidi';

  @override
  String get trainingMuscleBackTraps => 'Trapez';

  @override
  String get trainingMuscleBackUpper => 'Gornja leđa';

  @override
  String get trainingMuscleBiceps => 'Biceps';

  @override
  String get trainingMuscleCalves => 'Listovi';

  @override
  String get trainingMuscleChestAll => 'Grudi';

  @override
  String get trainingMuscleChestLower => 'Donje grudi';

  @override
  String get trainingMuscleChestUpper => 'Gornje grudi';

  @override
  String get trainingMuscleDeltsAll => 'Ramena';

  @override
  String get trainingMuscleDeltsFront => 'Prednje rame';

  @override
  String get trainingMuscleDeltsMedial => 'Bočno rame';

  @override
  String get trainingMuscleDeltsRear => 'Zadnje rame';

  @override
  String get trainingMuscleForearmsAll => 'Podlaktice';

  @override
  String get trainingMuscleForearmsBottom => 'Podlaktice (donja strana)';

  @override
  String get trainingMuscleForearmsTop => 'Podlaktice (gornja strana)';

  @override
  String get trainingMuscleGlutesAll => 'Gluteus';

  @override
  String get trainingMuscleGlutesMaximus => 'Veliki gluteus';

  @override
  String get trainingMuscleGlutesMedius => 'Srednji gluteus';

  @override
  String get trainingMuscleGlutesMinimus => 'Mali gluteus';

  @override
  String get trainingMuscleHamstrings => 'Zadnja loža';

  @override
  String get trainingMuscleMapLabel => 'Dijagram mišića';

  @override
  String get trainingMuscleMapLegendSecondary => 'Sekundarni';

  @override
  String get trainingMuscleMapLegendTarget => 'Ciljni';

  @override
  String get trainingMuscleMapNone => 'Nijedan mišić nije označen';

  @override
  String trainingMuscleMapPrimary(String muscles) {
    return 'Primarni: $muscles';
  }

  @override
  String trainingMuscleMapSecondary(String muscles) {
    return 'Sekundarni: $muscles';
  }

  @override
  String get trainingMuscleNeck => 'Vrat';

  @override
  String get trainingMuscleQuadsAll => 'Kvadriceps';

  @override
  String get trainingMuscleQuadsLateral => 'Spoljašnji kvadriceps';

  @override
  String get trainingMuscleQuadsMedial => 'Unutrašnji kvadriceps';

  @override
  String get trainingMuscleTricepsAll => 'Triceps';

  @override
  String get trainingMuscleTricepsLateral => 'Bočna glava tricepsa';

  @override
  String get trainingMuscleTricepsLong => 'Duga glava tricepsa';

  @override
  String get trainingMuscleTricepsMedial => 'Medijalna glava tricepsa';

  @override
  String get trainingPlanAddCoverPhoto => 'Dodaj naslovnu fotografiju';

  @override
  String get trainingPlanAddDrop => 'Dodaj drop';

  @override
  String get trainingPlanAddExerciseToSuperset => 'Dodaj vežbu u superseriju';

  @override
  String get trainingPlanAddSet => 'Dodaj seriju';

  @override
  String get trainingPlanAlternating => 'Naizmenično';

  @override
  String get trainingPlanAlternatingShort => 'Naizm.';

  @override
  String get trainingPlanCollapse => 'Skupi';

  @override
  String trainingPlanDeleteBody(String name) {
    return 'Trajno obrisati „$name“?';
  }

  @override
  String get trainingPlanDeleteTitle => 'Obrisati trening?';

  @override
  String get trainingPlanDescriptionLabel => 'Opis';

  @override
  String trainingPlanDropLine(int number, String details) {
    return 'Drop $number: $details';
  }

  @override
  String trainingPlanDropNumber(int number) {
    return 'Drop $number';
  }

  @override
  String get trainingPlanEditTitle => 'Izmeni trening';

  @override
  String get trainingPlanExpand => 'Proširi';

  @override
  String get trainingPlanMakeDropset => 'Napravi drop set';

  @override
  String get trainingPlanMusclesTrained => 'Mišići koji se treniraju';

  @override
  String get trainingPlanNameLabel => 'Naziv treninga *';

  @override
  String get trainingPlanNotes => 'Beleške';

  @override
  String get trainingPlanPickExercise => 'Izaberi vežbu';

  @override
  String get trainingPlanProgramme => 'Plan treninga';

  @override
  String get trainingPlanPublic => 'Javno';

  @override
  String get trainingPlanPublicSubtitle => 'Vidljivo svim korisnicima';

  @override
  String get trainingPlanRemoveDrop => 'Ukloni drop';

  @override
  String get trainingPlanRemoveExercise => 'Ukloni vežbu';

  @override
  String get trainingPlanRemoveSet => 'Ukloni seriju';

  @override
  String get trainingPlanReorderSet => 'Prevuci za promenu redosleda';

  @override
  String trainingPlanRestSeconds(int seconds) {
    return 'Odmor $seconds s';
  }

  @override
  String get trainingPlanSelectExercise => 'Izaberi vežbu…';

  @override
  String get trainingPlanSets => 'Serije';

  @override
  String get trainingPlanStartSession => 'Započni trening';

  @override
  String trainingPlateAvailable(String plates) {
    return 'Tegovi: $plates';
  }

  @override
  String get trainingPlateBar => 'Šipka';

  @override
  String get trainingPlateEachSide => 'Svaka strana';

  @override
  String get trainingPlateEmptyBar => 'Prazna šipka';

  @override
  String get trainingPlateEnterTarget =>
      'Unesi ciljnu težinu da vidiš tegove za svaku stranu.';

  @override
  String get trainingPlateNoWarmup =>
      'Cilj je jednak ili manji od šipke — tegovi za zagrevanje nisu potrebni.';

  @override
  String trainingPlateNotExact(
    String target,
    String closest,
    String difference,
  ) {
    return '$target ne može da se natovari tačno. Najbliže: $closest ($difference).';
  }

  @override
  String trainingPlatePerSide(String plates) {
    return 'Po strani: $plates';
  }

  @override
  String trainingPlateSuggestedRamp(String weight) {
    return 'Predlog zagrevanja do $weight';
  }

  @override
  String get trainingPlateTargetWeight => 'Ciljna težina';

  @override
  String get trainingPlateTitle => 'Kalkulator tegova';

  @override
  String trainingPlateTotal(String weight) {
    return 'Ukupno $weight';
  }

  @override
  String get trainingPlateWarmup => 'Zagrevanje';

  @override
  String get trainingProgressBestE1rm => 'Najbolji e1RM';

  @override
  String get trainingProgressBestVolume => 'Najveći volumen';

  @override
  String trainingProgressChartE1rm(String unit) {
    return 'Procenjeni 1RM ($unit)';
  }

  @override
  String trainingProgressChartVolume(String unit) {
    return 'Volumen treninga ($unit × ponavljanja)';
  }

  @override
  String trainingProgressChartWeight(String unit) {
    return 'Najteža serija ($unit)';
  }

  @override
  String trainingProgressE1rm(String weight) {
    return 'e1RM $weight';
  }

  @override
  String get trainingProgressEmptyMessage =>
      'Zabeleži trening i ovde će se pojaviti tvoj volumen, niz i lični rekordi.';

  @override
  String get trainingProgressEmptyTitle => 'Još nema zabeleženih treninga';

  @override
  String get trainingProgressExercises => 'Vežbe';

  @override
  String get trainingProgressFilterExercises => 'Filtriraj vežbe…';

  @override
  String get trainingProgressHeaviest => 'Najteže';

  @override
  String get trainingProgressLast30Days => 'poslednjih 30 dana';

  @override
  String trainingProgressLastSession(String when) {
    return 'Poslednji trening: $when';
  }

  @override
  String get trainingProgressMetricE1rm => 'e1RM';

  @override
  String get trainingProgressMetricVolume => 'Volumen';

  @override
  String get trainingProgressMetricWeight => 'Najveća težina';

  @override
  String get trainingProgressNoData => 'Nema podataka';

  @override
  String get trainingProgressNoExercises => 'Još nema zabeleženih vežbi';

  @override
  String get trainingProgressNoExercisesMatch => 'Nijedna vežba ne odgovara';

  @override
  String get trainingProgressNoRecentPrs =>
      'Nema novih ličnih rekorda u poslednjih 30 dana. Nadmaši svoj najbolji procenjeni 1RM na bilo kojoj vežbi da postaviš novi.';

  @override
  String get trainingProgressNoSessionsInRange =>
      'Nema treninga u ovom periodu';

  @override
  String get trainingProgressPersonalRecords => 'Lični rekordi';

  @override
  String get trainingProgressRange1m => '1 mes.';

  @override
  String get trainingProgressRange3m => '3 mes.';

  @override
  String get trainingProgressRange6m => '6 mes.';

  @override
  String get trainingProgressRangeAll => 'Sve';

  @override
  String get trainingProgressRecentPrs => 'Nedavni rekordi';

  @override
  String trainingProgressRepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ponavljanja',
      few: '$count ponavljanja',
      one: '$count ponavljanje',
    );
    return '$_temp0';
  }

  @override
  String get trainingProgressSeriesE1rm => 'Procenjeni 1RM';

  @override
  String get trainingProgressSeriesVolume => 'Volumen treninga';

  @override
  String get trainingProgressSeriesWeight => 'Najteža serija';

  @override
  String trainingProgressSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '$count trening',
    );
    return '$_temp0';
  }

  @override
  String get trainingProgressSessionsHeading => 'Treninzi';

  @override
  String trainingProgressSessionsInRange(String range) {
    return 'Treninzi ($range)';
  }

  @override
  String get trainingProgressStatSessions30d => 'Treninzi · 30 dana';

  @override
  String get trainingProgressStatSessions7d => 'Treninzi · 7 dana';

  @override
  String get trainingProgressStatStreak => 'Nedeljni niz';

  @override
  String get trainingProgressStatVolume30d => 'Volumen · 30 dana';

  @override
  String get trainingProgressStreakDone => 'Trenirao/la si ove nedelje';

  @override
  String get trainingProgressStreakKeep => 'Treniraj ove nedelje da ga zadržiš';

  @override
  String get trainingProgressStreakStart =>
      'Treniraj ove nedelje da ga započneš';

  @override
  String trainingProgressStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ned.',
      few: '$count ned.',
      one: '$count ned.',
    );
    return '$_temp0';
  }

  @override
  String get trainingProgressTabBody => 'Telo';

  @override
  String get trainingProgressTabTraining => 'Trening';

  @override
  String get trainingProgressTitle => 'Napredak';

  @override
  String trainingProgressTopWeight(String weight) {
    return 'Najviše $weight';
  }

  @override
  String trainingProgressTrendSemantics(String value) {
    return 'Trend, poslednja vrednost $value';
  }

  @override
  String get trainingProgressYesterday => 'Juče';

  @override
  String get trainingRepFailureShort => 'Otkaz';

  @override
  String get trainingRepTypeCount => 'Ponavljanja';

  @override
  String get trainingRepTypeFailure => 'Do otkaza';

  @override
  String trainingRepsTimes(int count) {
    return '${count}x';
  }

  @override
  String trainingRestAddSeconds(int seconds) {
    return '+$seconds s';
  }

  @override
  String trainingRestAddSecondsTooltip(int seconds) {
    return 'Dodaj $seconds sekundi';
  }

  @override
  String trainingRestPresetTooltip(String time) {
    return 'Odmor $time';
  }

  @override
  String trainingRestRemaining(String time) {
    return 'Preostalo odmora: $time';
  }

  @override
  String get trainingRestSkip => 'Preskoči';

  @override
  String get trainingRestTitle => 'Odmor';

  @override
  String trainingResumeCardBody(String name, String time) {
    return '$name · počeo u $time';
  }

  @override
  String get trainingResumeCardTitle => 'Trening u toku';

  @override
  String get trainingRoutineAdd => 'Dodaj';

  @override
  String get trainingRoutineDayHint => 'Dan';

  @override
  String get trainingRoutineDeleteTitle => 'Obrisati program?';

  @override
  String get trainingRoutineDeleteTooltip => 'Obriši program';

  @override
  String get trainingRoutineEditTitle => 'Izmeni program';

  @override
  String get trainingRoutineEditTooltip => 'Izmeni program';

  @override
  String get trainingRoutineInvalidNumber => 'Unesi ispravan broj';

  @override
  String get trainingRoutineInvalidWeeks => 'Unesi ispravan broj nedelja';

  @override
  String get trainingRoutineMine => 'Moj';

  @override
  String get trainingRoutineNameLabel => 'Naziv programa *';

  @override
  String get trainingRoutineNoTrainings => 'Još nema dodeljenih treninga';

  @override
  String get trainingRoutineNoTrainingsAdded => 'Još nema dodatih treninga';

  @override
  String get trainingRoutineNumWeeksHint => 'npr. 12';

  @override
  String get trainingRoutineNumWeeksLabel => 'Broj nedelja *';

  @override
  String get trainingRoutinePrivate => 'Privatno';

  @override
  String get trainingRoutineRemoveTraining => 'Ukloni trening';

  @override
  String get trainingRoutineRestDay => 'Dan odmora';

  @override
  String get trainingRoutineSchedule => 'Raspored';

  @override
  String get trainingRoutineScheduleType => 'Tip rasporeda';

  @override
  String get trainingRoutineSearchTrainingsHint => 'Pretraži treninge…';

  @override
  String trainingRoutineTrainingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '$count trening',
    );
    return '$_temp0';
  }

  @override
  String get trainingRoutineTrainingFallback => 'Trening';

  @override
  String trainingRoutineWeek(int week) {
    return 'Nedelja $week';
  }

  @override
  String trainingRoutineWeekShort(int week) {
    return 'Ned. $week';
  }

  @override
  String get trainingRoutineWeekShortHint => 'Ned.';

  @override
  String get trainingScheduleFixedWeeks => 'Fiksne nedelje';

  @override
  String get trainingScheduleHasClasses => 'ima časova';

  @override
  String trainingScheduleHours(int hours) {
    return '$hours h';
  }

  @override
  String trainingScheduleHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String trainingScheduleMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String trainingScheduleNextDay(String range) {
    return '$range (+1 dan)';
  }

  @override
  String get trainingScheduleNextWeek => 'Sledeća nedelja';

  @override
  String get trainingSchedulePreviousWeek => 'Prethodna nedelja';

  @override
  String get trainingScheduleThisWeek => 'Ove nedelje';

  @override
  String get trainingScheduleTitle => 'Raspored';

  @override
  String get trainingScheduleTomorrow => 'Sutra';

  @override
  String get trainingScheduleWildcard => 'Slobodan raspored';

  @override
  String get trainingScheduleYesterday => 'Juče';

  @override
  String get trainingSessionAddDrop => 'Dodaj drop';

  @override
  String get trainingSessionCommentAthlete => 'Sportista';

  @override
  String get trainingSessionCommentCoach => 'Trener';

  @override
  String trainingSessionCommentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentara',
      few: '$count komentara',
      one: '$count komentar',
    );
    return '$_temp0';
  }

  @override
  String get trainingSessionCommentDeleteMessage =>
      'Ovaj komentar će biti trajno uklonjen.';

  @override
  String get trainingSessionCommentDeleteTitle => 'Obrisati komentar?';

  @override
  String get trainingSessionCommentEditTitle => 'Izmeni komentar';

  @override
  String trainingSessionCommentEdited(String when) {
    return '$when · izmenjeno';
  }

  @override
  String get trainingSessionCommentHint => 'Dodaj komentar…';

  @override
  String get trainingSessionCommentOptions => 'Opcije komentara';

  @override
  String get trainingSessionCommentYou => 'Ti';

  @override
  String get trainingSessionComments => 'Komentari';

  @override
  String get trainingSessionDate => 'Datum';

  @override
  String get trainingSessionDeleteMessage =>
      'Ovaj zapis će biti trajno uklonjen.';

  @override
  String get trainingSessionDeleteSetTooltip => 'Obriši seriju';

  @override
  String get trainingSessionDeleteTitle => 'Obrisati trening?';

  @override
  String get trainingSessionDeleteTooltip => 'Obriši trening';

  @override
  String get trainingSessionDeletedUser => 'Obrisan korisnik';

  @override
  String get trainingSessionDetailTitle => 'Detalji treninga';

  @override
  String trainingSessionDropNumber(int number) {
    return 'Drop $number';
  }

  @override
  String get trainingSessionDuration => 'Trajanje';

  @override
  String trainingSessionDurationSemantics(String duration) {
    return 'Trajanje $duration';
  }

  @override
  String trainingSessionEditSetTitle(String title) {
    return 'Izmeni: $title';
  }

  @override
  String get trainingSessionEditSetTooltip => 'Izmeni seriju';

  @override
  String get trainingSessionFree => 'Slobodan trening';

  @override
  String get trainingSessionInProgress => 'U toku';

  @override
  String get trainingSessionNoComments =>
      'Još nema komentara. Treneri i sportista ovde mogu da ostave povratnu informaciju.';

  @override
  String get trainingSessionNoReps => 'Nema zabeleženih ponavljanja';

  @override
  String get trainingSessionNoSets => 'Nema zabeleženih serija';

  @override
  String get trainingSessionNote => 'Beleška';

  @override
  String get trainingSessionNotes => 'Beleške';

  @override
  String get trainingSessionPlanned => 'Trening po planu';

  @override
  String get trainingSessionRemoveDrop => 'Ukloni drop';

  @override
  String get trainingSessionRepType => 'Tip';

  @override
  String get trainingSessionRepsWholeNumber =>
      'Ponavljanja moraju biti ceo broj';

  @override
  String get trainingSessionResume => 'Nastavi';

  @override
  String get trainingSessionSendComment => 'Pošalji komentar';

  @override
  String get trainingSessionSetDeleteMessage =>
      'Ova zabeležena serija će biti trajno uklonjena.';

  @override
  String get trainingSessionSetDeleteTitle => 'Obrisati seriju?';

  @override
  String trainingSessionSetTitle(int number) {
    return 'Serija $number';
  }

  @override
  String trainingSessionSetTitleWithExercise(int number, String exercise) {
    return 'Serija $number · $exercise';
  }

  @override
  String trainingSessionSetsLogged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zabeleženih serija',
      few: '$count zabeležene serije',
      one: '$count zabeležena serija',
    );
    return '$_temp0';
  }

  @override
  String get trainingSessionTapToEdit => 'Dodirni seriju da je izmeniš.';

  @override
  String trainingSessionTodayAt(String time) {
    return 'Danas $time';
  }

  @override
  String get trainingSessionTrainer => 'Trener';

  @override
  String get trainingSessionWeightNumber => 'Težina mora biti broj';

  @override
  String trainingSessionYesterdayAt(String time) {
    return 'Juče $time';
  }

  @override
  String get trainingSessionsClassesTitle => 'Časovi';

  @override
  String get trainingSessionsEmpty => 'Još nema treninga';

  @override
  String get trainingSessionsEmptyHint => 'Dodirni + da započneš prvi trening';

  @override
  String get trainingSessionsMyProgress => 'Moj napredak';

  @override
  String get trainingSessionsNew => 'Novi trening';

  @override
  String get trainingSessionsNoClasses => 'Još nema časova';

  @override
  String get trainingSessionsNoClassesHint =>
      'Ovde će se pojaviti treninzi koje vodiš za članove';

  @override
  String get trainingSessionsTitle => 'Treninzi';

  @override
  String get trainingSetTypeCircuit => 'Kružni trening';

  @override
  String get trainingSetTypeDropset => 'Drop set';

  @override
  String get trainingSetTypeStandard => 'Klasična serija';

  @override
  String get trainingSetTypeSuperset => 'Superserija';

  @override
  String get trainingShiftAdd => 'Dodaj smenu';

  @override
  String trainingShiftAddOn(String day) {
    return 'Dodaj smenu — $day';
  }

  @override
  String get trainingShiftAddOne => 'Dodaj smenu';

  @override
  String get trainingShiftAdded => 'Smena je dodata';

  @override
  String trainingShiftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count smena',
      few: '$count smene',
      one: '$count smena',
    );
    return '$_temp0';
  }

  @override
  String get trainingShiftDelete => 'Obriši smenu';

  @override
  String trainingShiftDeleteMessage(String name, String day) {
    return 'Smena ($name, $day) biće uklonjena.';
  }

  @override
  String trainingShiftDeleteNotifyMessage(String name, String day) {
    return 'Smena ($name, $day) biće uklonjena i ta osoba će biti obaveštena.';
  }

  @override
  String get trainingShiftDeleteQuestion => 'Obrisati smenu?';

  @override
  String get trainingShiftDeleted => 'Smena je obrisana';

  @override
  String get trainingShiftEdit => 'Izmeni smenu';

  @override
  String trainingShiftEnd(String time) {
    return 'Kraj $time';
  }

  @override
  String trainingShiftEndsNextDay(String duration) {
    return '$duration · završava se sutradan';
  }

  @override
  String get trainingShiftFree =>
      'Slobodan/na si. Nove smene će se pojaviti ovde.';

  @override
  String get trainingShiftLoadFailed => 'Učitavanje smena nije uspelo';

  @override
  String get trainingShiftMyShifts => 'Moje smene';

  @override
  String get trainingShiftNew => 'Nova smena';

  @override
  String trainingShiftNextDays(int days) {
    return 'Narednih $days dana';
  }

  @override
  String get trainingShiftNextShifts => 'Sledeće smene';

  @override
  String get trainingShiftNoStaff => 'Nema zaposlenih za raspored';

  @override
  String get trainingShiftNoStaffMessage =>
      'Prvo dodaj zaposlene, zaposlene trenere ili trenere u ovu teretanu.';

  @override
  String get trainingShiftNoUpcoming => 'Nema predstojećih smena';

  @override
  String get trainingShiftNoUpcomingMessage =>
      'Kada te menadžer rasporedi, tvoje smene će se pojaviti ovde i dobićeš obaveštenje.';

  @override
  String get trainingShiftNone => 'Nema smena';

  @override
  String get trainingShiftNoneThisWeek => 'Nema smena ove nedelje';

  @override
  String get trainingShiftNoneThisWeekManage =>
      'Isplaniraj ko kada radi. Zaposleni dobijaju obaveštenja o svojim smenama.';

  @override
  String get trainingShiftNoneThisWeekMessage =>
      'Za ovu nedelju još niko nije raspoređen.';

  @override
  String get trainingShiftNoteHint => 'npr. Recepcija, otvaranje';

  @override
  String get trainingShiftNoteOptional => 'Napomena (opciono)';

  @override
  String get trainingShiftOnNow => 'U toku';

  @override
  String get trainingShiftOptions => 'Opcije smene';

  @override
  String get trainingShiftPickStaff => 'Izaberi ko radi u ovoj smeni';

  @override
  String get trainingShiftSeeAll => 'Prikaži sve';

  @override
  String get trainingShiftShifts => 'Smene';

  @override
  String get trainingShiftStaffMember => 'Zaposleni';

  @override
  String trainingShiftStart(String time) {
    return 'Početak $time';
  }

  @override
  String get trainingShiftUpdated => 'Smena je izmenjena';

  @override
  String get trainingSideBoth => 'Obe strane';

  @override
  String get trainingSideLeft => 'Leva';

  @override
  String get trainingSideRight => 'Desna';

  @override
  String get trainingStaffRoleTrainer => 'Trener';

  @override
  String trainingWeekProgram(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Program od $weeks nedelja',
      few: 'Program od $weeks nedelje',
      one: 'Program od $weeks nedelje',
    );
    return '$_temp0';
  }

  @override
  String trainingWorkoutsAssignedByMe(int count) {
    return 'Od mene ($count)';
  }

  @override
  String trainingWorkoutsAssignedFor(String name) {
    return 'Za: $name';
  }

  @override
  String get trainingWorkoutsAssignedForMember => 'Za člana';

  @override
  String trainingWorkoutsAssignedFrom(String name) {
    return 'Od: $name';
  }

  @override
  String get trainingWorkoutsAssignedFromCoach => 'Od tvog trenera';

  @override
  String trainingWorkoutsAssignedToMe(int count) {
    return 'Dodeljeno meni ($count)';
  }

  @override
  String get trainingWorkoutsByMeEmpty =>
      'Još nikome nisi dodelio program.\nOtvori program i dodirni Dodeli.';

  @override
  String get trainingWorkoutsClearSearch => 'Obriši pretragu';

  @override
  String get trainingWorkoutsCreate => 'Napravi';

  @override
  String get trainingWorkoutsMyRoutines => 'Moji programi';

  @override
  String get trainingWorkoutsMyTrainings => 'Moji treninzi';

  @override
  String get trainingWorkoutsNewRoutine => 'Novi program';

  @override
  String get trainingWorkoutsNewTraining => 'Novi trening';

  @override
  String get trainingWorkoutsNoTrainings => 'Nema pronađenih treninga';

  @override
  String get trainingWorkoutsSelfAssigned => 'Samostalno dodeljeno';

  @override
  String trainingWorkoutsSetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serija',
      few: '$count serije',
      one: '$count serija',
    );
    return '$_temp0';
  }

  @override
  String get trainingWorkoutsTabAssigned => 'Dodeljeno';

  @override
  String get trainingWorkoutsTabLibrary => 'Moja biblioteka';

  @override
  String get trainingWorkoutsTabRoutines => 'Programi';

  @override
  String get trainingWorkoutsTabTrainings => 'Treninzi';

  @override
  String get trainingWorkoutsTitle => 'Treninzi';

  @override
  String get trainingWorkoutsToMeEmpty =>
      'Još ti nije dodeljen nijedan program.\nOvde se prikazuju programi koje ti dodeli trener.';

  @override
  String get waterAdd => 'Dodaj';

  @override
  String waterAddCup(String amount) {
    return 'Dodaj $amount';
  }

  @override
  String waterAddFailed(String error) {
    return 'Piće nije upisano: $error';
  }

  @override
  String waterAdded(String amount) {
    return 'Dodato $amount';
  }

  @override
  String waterAddedGoal(String amount) {
    return 'Dodato $amount. Dnevni cilj ispunjen!';
  }

  @override
  String get waterAverage => 'Dnevni prosek';

  @override
  String waterBottleSemantics(String drunk, String goal, int percent) {
    return 'Voda danas: $drunk od $goal, $percent procenata';
  }

  @override
  String waterChartSemantics(int count, int reached) {
    return 'Voda po danu u poslednjih $count dana, od toga $reached sa ispunjenim ciljem';
  }

  @override
  String get waterCustom => 'Drugo';

  @override
  String get waterCustomInvalid => 'Unesi od 1 do 3000 ml';

  @override
  String get waterCustomLabel => 'Količina (ml)';

  @override
  String get waterCustomTitle => 'Dodaj vodu';

  @override
  String get waterDaysReached => 'Cilj ispunjen';

  @override
  String waterDaysReachedValue(int count, int total) {
    return '$count od $total dana';
  }

  @override
  String get waterGoalLine => 'Cilj';

  @override
  String get waterGoalReached => 'Cilj ispunjen!';

  @override
  String get waterHistory => 'Istorija';

  @override
  String waterHistoryDays(int count) {
    return '$count dana';
  }

  @override
  String waterLeft(String amount) {
    return 'Još $amount';
  }

  @override
  String waterLiters(String amount) {
    return '$amount l';
  }

  @override
  String get waterLoadFailed => 'Nismo uspeli da učitamo vodu.';

  @override
  String waterMl(String amount) {
    return '$amount ml';
  }

  @override
  String get waterNoEntries =>
      'Danas još ništa. Dodirni čašu da upišeš prvo piće.';

  @override
  String waterOfGoal(String goal) {
    return 'od $goal';
  }

  @override
  String get waterOpenTracker => 'Otvori praćenje vode';

  @override
  String waterProgress(String drunk, String goal) {
    return '$drunk od $goal';
  }

  @override
  String get waterReminderBody => 'Jedna čaša sada te drži na pravom putu.';

  @override
  String waterReminderBodyLeft(String amount) {
    return 'Još $amount do današnjeg cilja.';
  }

  @override
  String get waterReminderChannel => 'Podsetnici za vodu';

  @override
  String get waterReminderChannelDescription =>
      'Podsetnici da piješ vodu tokom dana';

  @override
  String get waterReminderTitle => 'Vreme je za vodu';

  @override
  String waterRemoved(String amount) {
    return 'Uklonjeno $amount';
  }

  @override
  String waterRingHint(String amount) {
    return 'Dodirni da dodaš $amount, zadrži da otvoriš praćenje vode';
  }

  @override
  String get waterSettingsAddCup => 'Dodaj veličinu';

  @override
  String get waterSettingsCups => 'Veličine čaša';

  @override
  String get waterSettingsCupsHelp =>
      'Do četiri veličine za brzo dodavanje, od 50 do 2000 ml.';

  @override
  String get waterSettingsGoal => 'Dnevni cilj';

  @override
  String waterSettingsGoalAuto(String amount) {
    return 'Automatski · $amount';
  }

  @override
  String get waterSettingsGoalAutoHelp =>
      'Oko 35 ml po kg tvoje poslednje težine (2,5 l bez nje). Dani sa treningom dodaju 500 ml.';

  @override
  String waterSettingsGoalCustom(String amount) {
    return 'Prilagođeno · $amount';
  }

  @override
  String get waterSettingsGoalCustomHelp =>
      'Tvoj cilj. Dani sa treningom i dalje dodaju 500 ml.';

  @override
  String get waterSettingsGoalTitle => 'Dnevni cilj za vodu';

  @override
  String get waterSettingsLess => 'Manje';

  @override
  String get waterSettingsMore => 'Više';

  @override
  String get waterSettingsPermissionDenied =>
      'Dozvoli obaveštenja za Gym Bro da bi dobijao podsetnike za vodu.';

  @override
  String get waterSettingsReminders => 'Podsetnici';

  @override
  String get waterSettingsRemindersHelp =>
      'Na svaka 2 sata od 9:00 do 21:00, dok ne ispuniš dnevni cilj.';

  @override
  String get waterSettingsRemoveCup => 'Ukloni ovu veličinu';

  @override
  String get waterSettingsUseAuto => 'Automatski';

  @override
  String get waterSettingsUseCustom => 'Prilagođeno';

  @override
  String get waterStreak => 'Zaredom';

  @override
  String waterStreakValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dana',
      one: '$count dan',
    );
    return '$_temp0';
  }

  @override
  String get waterTitle => 'Voda';

  @override
  String get waterTodayEntries => 'Današnja pića';

  @override
  String get waterUndo => 'Poništi';

  @override
  String waterWorkoutBonus(String amount) {
    return '+$amount zbog današnjeg treninga';
  }

  @override
  String get workoutCompleteDone => 'Gotovo';

  @override
  String get workoutCompleteDuration => 'Trajanje';

  @override
  String workoutCompleteForClient(String name) {
    return 'Upisano za: $name';
  }

  @override
  String get workoutCompleteFreezes => 'Zamrzavanja niza';

  @override
  String workoutCompleteMilestone(int count) {
    return '$count treninga zaredom!';
  }

  @override
  String workoutCompleteMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get workoutCompleteNotCounted =>
      'Ovaj trening se ne računa u niz. Treninzi se računaju kad su se već desili i upisani su do kraja sledećeg dana.';

  @override
  String get workoutCompletePrs => 'Rekordi';

  @override
  String workoutCompleteRankClimb(int rank, String gym) {
    return '#$rank u: $gym';
  }

  @override
  String workoutCompleteRankUp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gore $count mesta na tabeli nizova',
      few: 'Gore $count mesta na tabeli nizova',
      one: 'Gore 1 mesto na tabeli nizova',
    );
    return '$_temp0';
  }

  @override
  String get workoutCompleteSets => 'Serije';

  @override
  String get workoutCompleteShare => 'Podeli trening';

  @override
  String get workoutCompleteStreakLabel => 'treninga zaredom';

  @override
  String get workoutCompleteSubtitle => 'Odlično. Svako ponavljanje se računa.';

  @override
  String workoutCompleteTierUnlocked(String tier) {
    return '$tier otključan!';
  }

  @override
  String workoutCompleteTierUnlockedBody(int count) {
    return '$count treninga zaredom. Nova značka se vidi na tvom avataru.';
  }

  @override
  String get workoutCompleteTitle => 'Trening završen!';

  @override
  String workoutCompleteToNextTier(int count, String tier) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count treninga do: $tier',
      few: 'Još $count treninga do: $tier',
      one: 'Još 1 trening do: $tier',
    );
    return '$_temp0';
  }

  @override
  String get workoutCompleteViewStreak => 'Pogledaj niz';

  @override
  String get workoutCompleteVolume => 'Obim';

  @override
  String get workoutCompleteWeekOnTrack => 'Na dobrom putu';

  @override
  String workoutCompleteWeekPlanned(int done, int total) {
    return 'Ove nedelje: $done od $total planiranih treninga';
  }

  @override
  String workoutCompleteWeekTarget(int done, int required) {
    return 'Ove nedelje: $done od $required treninga';
  }

  @override
  String get workoutLogAddExercise => 'Dodaj vežbu';

  @override
  String get workoutLogAddToTrainings => 'Dodaj u treninge';

  @override
  String get workoutLogAddToTrainingsMessage =>
      'Sačuvaj ove vežbe, serije i težine kao trening da bi ga sledeći put upisao/la ili započeo/la jednim dodirom.';

  @override
  String get workoutLogAddToTrainingsTitle => 'Dodati u tvoje treninge?';

  @override
  String get workoutLogCalendarDone => 'Trening';

  @override
  String workoutLogCalendarSemantics(String title) {
    return 'Trening: $title';
  }

  @override
  String get workoutLogChooseTraining => 'Izaberi trening (nije obavezno)';

  @override
  String get workoutLogClearTraining => 'Bez treninga';

  @override
  String get workoutLogDate => 'Datum';

  @override
  String get workoutLogDuration => 'Trajanje';

  @override
  String get workoutLogExercises => 'Vežbe';

  @override
  String get workoutLogFutureError =>
      'Vreme početka ne može biti u budućnosti.';

  @override
  String get workoutLogFutureSlot => 'Trening možeš da upišeš kad počne.';

  @override
  String workoutLogMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get workoutLogMissingRepsError =>
      'Unesi broj ponavljanja za svaku seriju ili je prebaci na otkaz.';

  @override
  String get workoutLogNoExercisesError => 'Dodaj bar jednu vežbu.';

  @override
  String get workoutLogNoExercisesHint =>
      'Dodaj vežbe koje si radio/la ili izaberi trening iznad.';

  @override
  String get workoutLogNotNow => 'Ne sada';

  @override
  String get workoutLogPickTraining => 'Šta si trenirao/la?';

  @override
  String get workoutLogRemoveSet => 'Ukloni ovu seriju';

  @override
  String get workoutLogRepeatSet => 'Ponovi ovu seriju';

  @override
  String get workoutLogReplace => 'Zameni';

  @override
  String workoutLogReplaceMessage(String name) {
    return 'Vežbe koje si uneo/la biće zamenjene vežbama iz treninga $name.';
  }

  @override
  String get workoutLogReplaceTitle => 'Zameniti vežbe?';

  @override
  String get workoutLogReps => 'Ponavljanja';

  @override
  String get workoutLogSaved => 'Trening je upisan';

  @override
  String get workoutLogScheduleEmptyDay =>
      'Ništa za ovaj dan. Dodirni sat da upišeš trening.';

  @override
  String workoutLogSetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serija',
      few: '$count serije',
      one: '$count serija',
    );
    return '$_temp0';
  }

  @override
  String workoutLogSetNumber(int number) {
    return 'Serija $number';
  }

  @override
  String workoutLogSlotLabel(String time) {
    return '$time, upiši trening';
  }

  @override
  String get workoutLogStart => 'Početak';

  @override
  String get workoutLogTitle => 'Upiši trening';

  @override
  String get workoutLogTraining => 'Trening';

  @override
  String get workoutLogTrainingHelper =>
      'Izaberi trening da popuniš njegove vežbe ili ih dodaj ispod.';

  @override
  String get workoutPickerAssigned => 'Od tvog trenera';

  @override
  String workoutPickerLastLogged(String date) {
    return 'Poslednji put $date';
  }

  @override
  String get workoutPickerLibrary => 'Svi treninzi';

  @override
  String get workoutPickerNoResults => 'Nema pronađenih treninga';

  @override
  String get workoutPickerRecent => 'Već odrađeni';

  @override
  String get workoutPickerSearchHint => 'Pretraži treninge';

  @override
  String workoutTrainingCopyName(String name) {
    return '$name (kopija)';
  }

  @override
  String workoutTrainingCopySaved(String name) {
    return '„$name” je sačuvan u tvojim treninzima';
  }

  @override
  String get workoutTrainingInNoRoutine => 'Nije ni u jednoj tvojoj rutini';

  @override
  String get workoutTrainingLockedMessage =>
      'Ovaj trening već ima upisane sesije koje prikazuju njegove vežbe, pa se serije ne mogu menjati. I dalje možeš da menjaš naziv, fotografiju, beleške, vidljivost i rutine.';

  @override
  String get workoutTrainingNoRoutines => 'Još nisi napravio/la nijednu rutinu';

  @override
  String get workoutTrainingRoutines => 'Rutine';

  @override
  String get workoutTrainingRoutinesDone => 'Gotovo';

  @override
  String get workoutTrainingRoutinesHint =>
      'Tvoje rutine koje sadrže ovaj trening. U nove se dodaje na kraj; nedelju i dan podesi u rutini.';

  @override
  String get workoutTrainingRoutinesLoading => 'Učitavanje tvojih rutina…';

  @override
  String get workoutTrainingRoutinesUnavailable => 'Rutine nije moguće učitati';

  @override
  String get workoutTrainingSaveAsCopy => 'Sačuvaj kao novi trening';

  @override
  String wrappedActiveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'u $count različitih dana',
      one: 'u 1 danu',
    );
    return '$_temp0';
  }

  @override
  String get wrappedBadges => 'Osvojeni bedževi';

  @override
  String get wrappedBannerBody => 'Treninzi, dizanja, nizovi i još mnogo toga.';

  @override
  String get wrappedBannerCta => 'Pogledaj';

  @override
  String get wrappedBannerKicker => 'Gym Bro Wrapped';

  @override
  String wrappedBannerTitle(String year) {
    return 'Tvoja $year. u treningu je spremna';
  }

  @override
  String get wrappedBestLifts => 'Tvoja najjača dizanja (procenjeni 1RM)';

  @override
  String wrappedBestMonth(String month, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treninga',
      few: '$count treninga',
      one: '$count trening',
    );
    return 'Najjači mesec: $month, $_temp0';
  }

  @override
  String wrappedBusiestDay(String day) {
    return 'Tvoj dan: $day';
  }

  @override
  String wrappedChallenges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count završenih izazova',
      few: '$count završena izazova',
      one: '$count završen izazov',
    );
    return '$_temp0';
  }

  @override
  String wrappedCheckIns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dolazaka',
      few: 'dolaska',
      one: 'dolazak',
    );
    return '$_temp0';
  }

  @override
  String wrappedClasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odrađenih časova',
      few: '$count odrađena časa',
      one: '$count odrađen čas',
    );
    return '$_temp0';
  }

  @override
  String get wrappedClose => 'Zatvori';

  @override
  String get wrappedDone => 'Gotovo';

  @override
  String wrappedEmptyBody(String year) {
    return 'U $year. ništa nije upisano. Tvoj sledeći Wrapped počinje sledećim treningom.';
  }

  @override
  String get wrappedEmptyTitle => 'Mirna godina';

  @override
  String get wrappedFavouriteGym => 'Tvoja druga kuća';

  @override
  String wrappedFavouriteHour(String time) {
    return 'Omiljeno vreme za trening: $time';
  }

  @override
  String wrappedFirstWorkout(String date) {
    return 'Sve je počelo $date.';
  }

  @override
  String get wrappedGymKicker => 'U teretani';

  @override
  String wrappedHours(String hours) {
    return '$hours sati treninga';
  }

  @override
  String wrappedInARow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'treninga zaredom',
      few: 'treninga zaredom',
      one: 'trening zaredom',
    );
    return '$_temp0';
  }

  @override
  String get wrappedIntroHint => 'Dodirni za početak';

  @override
  String get wrappedIntroKicker => 'Tvoja godina treninga';

  @override
  String get wrappedIntroWord => 'Wrapped';

  @override
  String wrappedLiftDetail(String weight, int reps) {
    return '$weight × $reps';
  }

  @override
  String get wrappedLoadFailed => 'Nije moguće učitati tvoj Wrapped.';

  @override
  String get wrappedLongestStreak => 'Najduži niz';

  @override
  String get wrappedNext => 'Sledeće';

  @override
  String wrappedNoData(String year) {
    return 'U $year. nije upisan nijedan trening.';
  }

  @override
  String wrappedNotYet(String year, String date) {
    return 'Tvoj Wrapped za $year. otvara se $date.';
  }

  @override
  String wrappedPrCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'novih rekorda',
      few: 'nova rekorda',
      one: 'novi rekord',
      zero: 'Nema novih rekorda',
    );
    return '$_temp0';
  }

  @override
  String get wrappedPrKicker => 'Lični rekordi';

  @override
  String get wrappedPrevious => 'Prethodno';

  @override
  String get wrappedRetry => 'Pokušaj ponovo';

  @override
  String get wrappedRhythmKicker => 'Tvoj ritam';

  @override
  String wrappedSetsReps(String sets, String reps) {
    return '$sets serija · $reps ponavljanja';
  }

  @override
  String get wrappedShare => 'Podeli u priču';

  @override
  String get wrappedShareFailed => 'Nije moguće napraviti sliku.';

  @override
  String wrappedSlideLabel(int index, int count) {
    return 'Slajd $index od $count';
  }

  @override
  String get wrappedStreakKicker => 'Doslednost';

  @override
  String get wrappedSummaryDays => 'Aktivni dani';

  @override
  String get wrappedSummaryHours => 'Sati';

  @override
  String get wrappedSummaryKicker => 'To je to';

  @override
  String get wrappedSummaryPrs => 'Rekordi';

  @override
  String get wrappedSummaryStreak => 'Najbolji niz';

  @override
  String get wrappedSummaryTop => 'Omiljena vežba';

  @override
  String get wrappedSummaryVolume => 'Podignuto';

  @override
  String get wrappedSummaryWorkouts => 'Treninzi';

  @override
  String get wrappedTitle => 'Gym Bro Wrapped';

  @override
  String get wrappedTopKicker => 'Vežbe koje si najviše radio';

  @override
  String wrappedTopSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serija',
      few: '$count serije',
      one: '$count serija',
    );
    return '$_temp0';
  }

  @override
  String wrappedVolumeCars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To je otprilike $count automobila 🚗',
      few: 'To su otprilike $count automobila 🚗',
      one: 'To je otprilike $count automobil 🚗',
    );
    return '$_temp0';
  }

  @override
  String wrappedVolumeElephants(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To je otprilike $count slonova 🐘',
      few: 'To su otprilike $count slona 🐘',
      one: 'To je otprilike $count slon 🐘',
    );
    return '$_temp0';
  }

  @override
  String get wrappedVolumeKicker => 'Ukupno si podigao';

  @override
  String wrappedVolumePianos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To je otprilike $count klavira 🎹',
      few: 'To su otprilike $count klavira 🎹',
      one: 'To je otprilike $count klavir 🎹',
    );
    return '$_temp0';
  }

  @override
  String get wrappedWorkoutsKicker => 'Ove godine si odradio';

  @override
  String wrappedWorkoutsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'treninga',
      few: 'treninga',
      one: 'trening',
    );
    return '$_temp0';
  }
}
