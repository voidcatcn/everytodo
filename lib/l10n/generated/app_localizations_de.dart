// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'Jede Kleinigkeit zählt.';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionDelete => 'Löschen';

  @override
  String get actionClose => 'Schließen';

  @override
  String get actionUndo => 'Rückgängig';

  @override
  String get actionConfirm => 'Bestätigen';

  @override
  String get navToday => 'Heute';

  @override
  String get navUpcoming => 'Bevorstehend';

  @override
  String get navAll => 'Alle';

  @override
  String get navCompleted => 'Abgeschlossen';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get tasksTodayTitle => 'Heutige Aufgaben';

  @override
  String get tasksUpcomingTitle => 'Kommende Aufgaben';

  @override
  String get tasksAllTitle => 'Alle Aufgaben';

  @override
  String get tasksCompletedTitle => 'Abgeschlossene Aufgaben';

  @override
  String get filteredResults => 'Gefilterte Ergebnisse';

  @override
  String resultCount(int count) {
    return 'Ergebnisse: $count';
  }

  @override
  String get noScheduleToday => 'Für heute nichts geplant';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total erledigt · $streak Tage in Folge';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'Geplant: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'Offen: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'Erledigt: $count';
  }

  @override
  String get searchTasks => 'Aufgaben suchen';

  @override
  String get collapseSearch => 'Suche schließen';

  @override
  String get newTask => 'Neue Aufgabe';

  @override
  String get filterTasks => 'Aufgaben filtern';

  @override
  String get collapseFilters => 'Filter schließen';

  @override
  String get moreActions => 'Weitere Aktionen';

  @override
  String get batchSelect => 'Mehrere auswählen';

  @override
  String get searchTasksOrNotes => 'Aufgaben oder Notizen suchen';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get filterAll => 'Alle';

  @override
  String get clearCategoryFilter => 'Kategoriefilter löschen';

  @override
  String get taskAdded => 'Zur Liste hinzugefügt.';

  @override
  String get taskUpdated => 'Aufgabe aktualisiert.';

  @override
  String get taskDeleted => 'Aufgabe gelöscht.';

  @override
  String get exitSelection => 'Auswahl verlassen';

  @override
  String selectedCount(int count) {
    return 'Ausgewählt: $count';
  }

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get deleteSelectedTasks => 'Ausgewählte Aufgaben löschen';

  @override
  String deleteSelectedCount(int count) {
    return 'Löschen ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'Aufgaben löschen? ($count)';
  }

  @override
  String get deleteIrreversible => 'Dies kann nicht rückgängig gemacht werden.';

  @override
  String deletedTasksMessage(int count) {
    return 'Gelöschte Aufgaben: $count.';
  }

  @override
  String get allDoneToday => 'Alles für heute ist erledigt.';

  @override
  String get praiseCompleted =>
      'Erledigt. Mach weiter in deinem eigenen Tempo.';

  @override
  String get praiseSmallStep => 'Dieser kleine Schritt zählt.';

  @override
  String get praiseNiceWork => 'Gute Arbeit. Halte deinen Rhythmus.';

  @override
  String get praiseCrisp => 'Sauber erledigt.';

  @override
  String get praiseProgress => 'Heute bist du ein Stück weitergekommen.';

  @override
  String get emptyFilteredTitle => 'Keine passenden Aufgaben';

  @override
  String get emptyTodayTitle => 'Heute fühlt sich leicht an';

  @override
  String get emptyUpcomingTitle => 'Noch nichts geplant';

  @override
  String get emptyAllTitle => 'Keine offenen Aufgaben';

  @override
  String get emptyCompletedTitle => 'Noch keine abgeschlossenen Aufgaben';

  @override
  String get emptyFilteredDescription =>
      'Versuche einen anderen Suchbegriff oder eine andere Kategorie.';

  @override
  String get emptyTodayDescription =>
      'Füge eine kleine Sache hinzu, die du heute erledigen möchtest.';

  @override
  String get emptyUpcomingDescription =>
      'Schreibe auf, was du später tun möchtest.';

  @override
  String get emptyAllDescription => 'Füge eine neue Aufgabe hinzu.';

  @override
  String get emptyCompletedDescription =>
      'Deine erledigten Aufgaben erscheinen hier.';

  @override
  String get clearFilters => 'Filter löschen';

  @override
  String get addTask => 'Aufgabe hinzufügen';

  @override
  String get categoryInbox => 'Posteingang';

  @override
  String get categoryPersonal => 'Persönlich';

  @override
  String get categoryWork => 'Arbeit';

  @override
  String get categoryHealth => 'Gesundheit';

  @override
  String get categoryStudy => 'Studium';

  @override
  String get priorityLow => 'Niedrige Priorität';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityHigh => 'Hohe Priorität';

  @override
  String get priorityBadge => 'Priorität';

  @override
  String overdueDate(String date) {
    return 'Überfällig · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'Jeden $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'Monatlich am Tag $day';
  }

  @override
  String get editTask => 'Aufgabe bearbeiten';

  @override
  String get selectTask => 'Aufgabe auswählen';

  @override
  String get deselectTask => 'Aufgabe abwählen';

  @override
  String get markIncomplete => 'Als unvollständig markieren';

  @override
  String get completeTask => 'Aufgabe abschließen';

  @override
  String get addTaskHeading => 'Eine kleine Sache notieren';

  @override
  String get editTaskHeading => 'Aufgabe bearbeiten';

  @override
  String get addTaskSubtitle =>
      'Du musst nicht den ganzen Weg sehen, nur den nächsten Schritt.';

  @override
  String get editTaskSubtitle =>
      'Passe die Details an das an, was du jetzt brauchst.';

  @override
  String get taskTitleLabel => 'Was muss erledigt werden?';

  @override
  String get taskTitleHint =>
      'Zum Beispiel: Die Lesenotizen dieser Woche sortieren';

  @override
  String get taskTitleValidation => 'Schreibe zuerst eine Aufgabe auf.';

  @override
  String get taskNoteLabel => 'Notizen (optional)';

  @override
  String get taskNoteHint =>
      'Hinterlasse ein wenig Kontext für dein zukünftiges Ich';

  @override
  String get taskCategoryField => 'Kategorie';

  @override
  String get taskPriorityField => 'Priorität';

  @override
  String get deleteTaskTooltip => 'Aufgabe löschen';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get addToTodo => 'Zur Liste hinzufügen';

  @override
  String get scheduleAndRepeat => 'Planen und wiederholen';

  @override
  String get repeatNone => 'Wiederholt sich nicht';

  @override
  String get repeatWeekly => 'Wöchentlich';

  @override
  String get repeatMonthly => 'Monatlich';

  @override
  String get noDueDate => 'Kein Datum';

  @override
  String get dueToday => 'Heute';

  @override
  String get dueTomorrow => 'Morgen';

  @override
  String get selectDate => 'Datum auswählen';

  @override
  String nextOccurrence(String date) {
    return 'Weiter: $date';
  }

  @override
  String get weekdayField => 'Wochentag';

  @override
  String get dayOfMonthField => 'Tag des Monats';

  @override
  String dayOfMonthOption(int day) {
    return 'Tag $day';
  }

  @override
  String get monthlyFallback =>
      'Wenn dieser Tag nicht existiert, wird die Aufgabe auf den letzten Tag des Monats verschoben.';

  @override
  String get chooseTaskDate => 'Aufgabendatum wählen';

  @override
  String get deleteTaskTitle => 'Diese Aufgabe löschen?';

  @override
  String get deleteTaskContent =>
      'Dies kann nicht rückgängig gemacht werden. Dein anderer Fortschritt bleibt unberührt.';

  @override
  String get keepTask => 'Behalten';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsIntro => 'Stimme Every ToDo auf deinen Rhythmus ab.';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystem => 'System';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'Bewegung und Rückmeldung';

  @override
  String get quickMode => 'Schnellmodus';

  @override
  String get quickModeDescription =>
      'Behalte nur die Animation für Häkchen, Umschalten und kurzes Feedback.';

  @override
  String get haptics => 'Haptik';

  @override
  String get hapticsDescription =>
      'Eine sanfte Vibration beim Abschließen einer Aufgabe auf unterstützten Geräten.';

  @override
  String get quickMotionStatus =>
      'MD3E-Schnellbewegung ist aktiviert: Das Feedback bleibt knackig, während die Abschlüsse befriedigend bleiben.';

  @override
  String get fullMotionStatus =>
      'Volle MD3E-Bewegung ist an: Federn, Konfetti und Feier-Feedback erscheinen zusammen.';

  @override
  String get platforms => 'Plattformübergreifend';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'Ein gemeinsamer Flutter-Kern und eine adaptive Oberfläche.';

  @override
  String get webPlatformDescription =>
      'Aufgaben werden im lokalen Speicher des Browsers gespeichert, ohne Backend-Server.';

  @override
  String get harmonyPlatformDescription =>
      'Über die Flutter OHOS Toolchain verbunden, ohne den Kern zu ändern.';

  @override
  String get adapterBadge => 'Adapter';

  @override
  String get navigation => 'Ansichten';

  @override
  String get watchTitle => 'Wearables';

  @override
  String get watchDescription =>
      'Uhrtaugliches adaptives Layout mit größeren Bedienelementen und schnellen Aufgabenaktionen.';

  @override
  String get yesterday => 'Gestern';

  @override
  String daysFromNow(int count) {
    return 'In $count Tagen';
  }

  @override
  String daysAgo(int count) {
    return 'Vor $count Tagen';
  }

  @override
  String get storageSaveFailed =>
      'Änderungen konnten nicht gespeichert werden. Deine Aufgaben bleiben in dieser Sitzung; prüfe den Speicher und versuche es erneut.';

  @override
  String get actionRetry => 'Erneut versuchen';

  @override
  String get storageLoadFailed =>
      'Gespeicherte Aufgaben konnten nicht gelesen werden. Die Originaldaten wurden zur Wiederherstellung aufbewahrt.';

  @override
  String get languageChineseTraditional => '繁體中文';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageJapanese => '日本語';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageKorean => '한국어';

  @override
  String get languageItalian => 'Italiano';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageIndonesian => 'Bahasa Indonesia';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get reminders => 'Erinnerungen';

  @override
  String get notificationsEnabled => 'Erinnerungen aktivieren';

  @override
  String get notificationsDescription =>
      'Unterwegs Systembenachrichtigungen, am Desktop Hinweise innerhalb der App.';

  @override
  String get notificationLeadTime => 'Vorher erinnern';

  @override
  String get notificationLeadDescription =>
      'Legt fest, wie früh eine Erinnerung vor der geplanten Zeit erscheint.';

  @override
  String get notificationPermissionFailed =>
      'Die Benachrichtigungsberechtigung wurde nicht erteilt. Erinnerungen kommen möglicherweise nicht an.';

  @override
  String get dueTime => 'Uhrzeit';

  @override
  String get clearDueTime => 'Uhrzeit entfernen';

  @override
  String get estimatedDuration => 'Geschätzte Dauer';

  @override
  String get minutesUnit => 'Min.';

  @override
  String reminderMinutes(int minutes) {
    return 'Geschätzt: $minutes Min.';
  }

  @override
  String get urgentTask => 'Dringende Aufgabe';

  @override
  String get urgentTaskDescription =>
      'Aufgaben mit hoher Priorität verwenden dringende Erinnerungen, einschließlich Android-Bedienungshilfe und bildschirmfüllender Desktop-Hinweise.';

  @override
  String get enableAccessibility => 'Bedienungshilfe aktivieren';

  @override
  String get accessibilityEnabled => 'Bedienungshilfe aktiviert';

  @override
  String get urgentAccessibilityDescription =>
      'Erlaubt Every ToDo, dringende Erinnerungen automatisch zu öffnen. Wird nur für dringende Aufgaben genutzt.';

  @override
  String get urgentTakeoverTitle => 'Dringende Aufgabe';

  @override
  String get reminderOpen => 'Aufgabe ansehen';

  @override
  String get reminderLater => 'Später';

  @override
  String get startNow => 'Jetzt starten';

  @override
  String get deviceMismatchTitle => 'Gerätetyp stimmt nicht überein';

  @override
  String get deviceMismatchPhoneBuild =>
      'Diese Version ist für Smartphones und Tablets vorgesehen und kann nicht auf einer Uhr ausgeführt werden. Installiere die Wear OS-Uhrenversion.';

  @override
  String get deviceMismatchWatchBuild =>
      'Dies ist die Wear OS-Uhrenversion und kann nicht auf diesem Gerät ausgeführt werden. Installiere die Standardversion für deine Plattform.';
}
