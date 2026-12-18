// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'Ogni piccola cosa conta.';

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionDelete => 'Elimina';

  @override
  String get actionClose => 'Chiudi';

  @override
  String get actionUndo => 'Annulla azione';

  @override
  String get actionConfirm => 'Conferma';

  @override
  String get navToday => 'Oggi';

  @override
  String get navUpcoming => 'In arrivo';

  @override
  String get navAll => 'Tutti';

  @override
  String get navCompleted => 'Completati';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get tasksTodayTitle => 'Attività di oggi';

  @override
  String get tasksUpcomingTitle => 'Prossime attività';

  @override
  String get tasksAllTitle => 'Tutte le attività';

  @override
  String get tasksCompletedTitle => 'Attività completate';

  @override
  String get filteredResults => 'Risultati filtrati';

  @override
  String resultCount(int count) {
    return 'Risultati: $count';
  }

  @override
  String get noScheduleToday => 'Niente programmato per oggi';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total completate · serie di $streak giorni';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'Programmate: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'Aperte: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'Completate: $count';
  }

  @override
  String get searchTasks => 'Cerca attività';

  @override
  String get collapseSearch => 'Chiudi ricerca';

  @override
  String get newTask => 'Nuova attività';

  @override
  String get filterTasks => 'Filtra attività';

  @override
  String get collapseFilters => 'Chiudi filtri';

  @override
  String get moreActions => 'Altre azioni';

  @override
  String get batchSelect => 'Seleziona multipli';

  @override
  String get searchTasksOrNotes => 'Cerca attività o note';

  @override
  String get clearSearch => 'Cancella ricerca';

  @override
  String get filterAll => 'Tutti';

  @override
  String get clearCategoryFilter => 'Azzera filtro categoria';

  @override
  String get taskAdded => 'Aggiunto alla tua lista.';

  @override
  String get taskUpdated => 'Attività aggiornata.';

  @override
  String get taskDeleted => 'Attività eliminata.';

  @override
  String get exitSelection => 'Esci dalla selezione';

  @override
  String selectedCount(int count) {
    return 'Selezionate: $count';
  }

  @override
  String get selectAll => 'Seleziona tutto';

  @override
  String get deleteSelectedTasks => 'Elimina attività selezionate';

  @override
  String deleteSelectedCount(int count) {
    return 'Elimina ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'Eliminare le attività? ($count)';
  }

  @override
  String get deleteIrreversible => 'Questa azione non può essere annullata.';

  @override
  String deletedTasksMessage(int count) {
    return 'Attività eliminate: $count.';
  }

  @override
  String get allDoneToday => 'Tutto per oggi è fatto.';

  @override
  String get praiseCompleted => 'Fatto. Continua al tuo ritmo.';

  @override
  String get praiseSmallStep => 'Quel piccolo passo conta.';

  @override
  String get praiseNiceWork => 'Bel lavoro. Mantieni il tuo ritmo.';

  @override
  String get praiseCrisp => 'Ben fatto.';

  @override
  String get praiseProgress => 'Oggi si è fatto un piccolo passo avanti.';

  @override
  String get emptyFilteredTitle => 'Nessun compito corrispondente';

  @override
  String get emptyTodayTitle => 'La giornata è leggera';

  @override
  String get emptyUpcomingTitle => 'Ancora nulla in programma';

  @override
  String get emptyAllTitle => 'Nessun compito aperto';

  @override
  String get emptyCompletedTitle => 'Ancora nessun compito completato';

  @override
  String get emptyFilteredDescription =>
      'Prova un termine di ricerca o una categoria diversa.';

  @override
  String get emptyTodayDescription =>
      'Aggiungi una piccola cosa che vuoi finire oggi.';

  @override
  String get emptyUpcomingDescription =>
      'Scrivi quello che vuoi fare più tardi.';

  @override
  String get emptyAllDescription => 'Aggiungi un nuovo compito.';

  @override
  String get emptyCompletedDescription =>
      'I tuoi compiti completati appariranno qui.';

  @override
  String get clearFilters => 'Cancella filtri';

  @override
  String get addTask => 'Aggiungi attività';

  @override
  String get categoryInbox => 'Posta in arrivo';

  @override
  String get categoryPersonal => 'Personale';

  @override
  String get categoryWork => 'Lavoro';

  @override
  String get categoryHealth => 'Salute';

  @override
  String get categoryStudy => 'Studio';

  @override
  String get priorityLow => 'Bassa priorità';

  @override
  String get priorityNormal => 'Normale';

  @override
  String get priorityHigh => 'Alta priorità';

  @override
  String get priorityBadge => 'Priorità';

  @override
  String overdueDate(String date) {
    return 'Scaduto · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'Ogni $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'Mensile il giorno $day';
  }

  @override
  String get editTask => 'Modifica attività';

  @override
  String get selectTask => 'Seleziona attività';

  @override
  String get deselectTask => 'Deseleziona attività';

  @override
  String get markIncomplete => 'Segna come incompleto';

  @override
  String get completeTask => 'Completa attività';

  @override
  String get addTaskHeading => 'Annota una piccola cosa';

  @override
  String get editTaskHeading => 'Modifica il compito';

  @override
  String get addTaskSubtitle =>
      'Non serve vedere tutta la strada, basta il prossimo passo.';

  @override
  String get editTaskSubtitle => 'Adatta i dettagli a ciò che ti serve adesso.';

  @override
  String get taskTitleLabel => 'Cosa devi fare?';

  @override
  String get taskTitleHint =>
      'Per esempio: organizza gli appunti di lettura di questa settimana';

  @override
  String get taskTitleValidation => 'Scrivi prima un compito.';

  @override
  String get taskNoteLabel => 'Note (opzionali)';

  @override
  String get taskNoteHint => 'Lascia un po’ di contesto al tuo io futuro';

  @override
  String get taskCategoryField => 'Categoria';

  @override
  String get taskPriorityField => 'Priorità';

  @override
  String get deleteTaskTooltip => 'Elimina compito';

  @override
  String get saveChanges => 'Salva modifiche';

  @override
  String get addToTodo => 'Aggiungi alla lista';

  @override
  String get scheduleAndRepeat => 'Programma e ripeti';

  @override
  String get repeatNone => 'Non si ripete';

  @override
  String get repeatWeekly => 'Settimanale';

  @override
  String get repeatMonthly => 'Mensile';

  @override
  String get noDueDate => 'Nessuna data';

  @override
  String get dueToday => 'Oggi';

  @override
  String get dueTomorrow => 'Domani';

  @override
  String get selectDate => 'Seleziona data';

  @override
  String nextOccurrence(String date) {
    return 'Successivo: $date';
  }

  @override
  String get weekdayField => 'Giorno della settimana';

  @override
  String get dayOfMonthField => 'Giorno del mese';

  @override
  String dayOfMonthOption(int day) {
    return 'Giorno $day';
  }

  @override
  String get monthlyFallback =>
      'Se quel giorno non esiste, l\'attività viene spostata all\'ultimo giorno del mese.';

  @override
  String get chooseTaskDate => 'Scegli la data dell\'attività';

  @override
  String get deleteTaskTitle => 'Eliminare questa attività?';

  @override
  String get deleteTaskContent =>
      'Questa operazione non può essere annullata. Gli altri tuoi progressi non sono influenzati.';

  @override
  String get keepTask => 'Mantieni';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsIntro => 'Adatta Every ToDo al tuo ritmo.';

  @override
  String get appearance => 'Aspetto';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get language => 'Lingua';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'Movimento e feedback';

  @override
  String get quickMode => 'Modalità rapida';

  @override
  String get quickModeDescription =>
      'Mantieni solo l’animazione di spunta, cambio e feedback breve.';

  @override
  String get haptics => 'Feedback aptico';

  @override
  String get hapticsDescription =>
      'Una leggera vibrazione quando completi un’attività sui dispositivi supportati.';

  @override
  String get quickMotionStatus =>
      'Il movimento rapido MD3E è attivo: il feedback rimane nitido mentre le completazioni restano soddisfacenti.';

  @override
  String get fullMotionStatus =>
      'Il movimento completo MD3E è attivo: molle, coriandoli e feedback di celebrazione compaiono insieme.';

  @override
  String get platforms => 'Multipiattaforma';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'Un unico nucleo Flutter e un’interfaccia adattiva.';

  @override
  String get webPlatformDescription =>
      'Le attività sono memorizzate nel localStorage del browser senza un server backend.';

  @override
  String get harmonyPlatformDescription =>
      'Connesso tramite la toolchain Flutter OHOS senza modificare il core.';

  @override
  String get adapterBadge => 'Adattatore';

  @override
  String get navigation => 'Viste';

  @override
  String get watchTitle => 'Dispositivi indossabili';

  @override
  String get watchDescription =>
      'Layout adattivo per orologi con controlli più grandi e azioni rapide.';

  @override
  String get yesterday => 'Ieri';

  @override
  String daysFromNow(int count) {
    return 'Tra $count giorni';
  }

  @override
  String daysAgo(int count) {
    return '$count giorni fa';
  }

  @override
  String get storageSaveFailed =>
      'Impossibile salvare le modifiche. Le attività restano in questa sessione; controlla lo spazio di archiviazione e riprova.';

  @override
  String get actionRetry => 'Riprova';

  @override
  String get storageLoadFailed =>
      'Impossibile leggere le attività salvate. I dati originali sono stati conservati per il recupero.';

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
  String get reminders => 'Promemoria';

  @override
  String get notificationsEnabled => 'Attiva promemoria';

  @override
  String get notificationsDescription =>
      'Notifiche di sistema su mobile e avvisi nell’app sul computer.';

  @override
  String get notificationLeadTime => 'Avvisa in anticipo';

  @override
  String get notificationLeadDescription =>
      'Stabilisce quanto prima deve apparire il promemoria rispetto all’orario previsto.';

  @override
  String get notificationPermissionFailed =>
      'Il permesso per le notifiche non è stato concesso. I promemoria potrebbero non arrivare.';

  @override
  String get dueTime => 'Ora';

  @override
  String get clearDueTime => 'Rimuovi ora';

  @override
  String get estimatedDuration => 'Tempo stimato';

  @override
  String get minutesUnit => 'min';

  @override
  String reminderMinutes(int minutes) {
    return 'Tempo stimato: $minutes min';
  }

  @override
  String get urgentTask => 'Attività urgente';

  @override
  String get urgentTaskDescription =>
      'Le attività ad alta priorità usano promemoria urgenti, inclusa la presa in carico tramite accessibilità Android e gli avvisi a schermo intero su desktop.';

  @override
  String get enableAccessibility => 'Attiva il controllo tramite accessibilità';

  @override
  String get accessibilityEnabled => 'Controllo tramite accessibilità attivo';

  @override
  String get urgentAccessibilityDescription =>
      'Consente a Every ToDo di aprire automaticamente i promemoria urgenti. Solo per le attività urgenti.';

  @override
  String get urgentTakeoverTitle => 'Attività urgente';

  @override
  String get reminderOpen => 'Vedi attività';

  @override
  String get reminderLater => 'Più tardi';

  @override
  String get startNow => 'Inizia ora';

  @override
  String get deviceMismatchTitle => 'Tipo di dispositivo non compatibile';

  @override
  String get deviceMismatchPhoneBuild =>
      'Questa versione è per telefoni e tablet e non può essere eseguita su un orologio. Installa la versione per Wear OS.';

  @override
  String get deviceMismatchWatchBuild =>
      'Questa è la versione per orologio Wear OS e non può essere eseguita su questo dispositivo. Installa la versione standard per la tua piattaforma.';
}
