// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'Chaque petite chose compte.';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionClose => 'Fermer';

  @override
  String get actionUndo => 'Annuler';

  @override
  String get actionConfirm => 'Confirmer';

  @override
  String get navToday => 'Aujourd\'hui';

  @override
  String get navUpcoming => 'À venir';

  @override
  String get navAll => 'Tous';

  @override
  String get navCompleted => 'Terminés';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get tasksTodayTitle => 'Tâches du jour';

  @override
  String get tasksUpcomingTitle => 'Tâches à venir';

  @override
  String get tasksAllTitle => 'Toutes les tâches';

  @override
  String get tasksCompletedTitle => 'Tâches terminées';

  @override
  String get filteredResults => 'Résultats filtrés';

  @override
  String resultCount(int count) {
    return 'Résultats : $count';
  }

  @override
  String get noScheduleToday => 'Rien de prévu pour aujourd\'hui';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total terminées · série de $streak jours';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'Planifiées : $count';
  }

  @override
  String openTaskCount(int count) {
    return 'Ouvertes : $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'Terminées : $count';
  }

  @override
  String get searchTasks => 'Rechercher des tâches';

  @override
  String get collapseSearch => 'Fermer la recherche';

  @override
  String get newTask => 'Nouvelle tâche';

  @override
  String get filterTasks => 'Filtrer les tâches';

  @override
  String get collapseFilters => 'Fermer les filtres';

  @override
  String get moreActions => 'Plus d\'actions';

  @override
  String get batchSelect => 'Sélectionner plusieurs';

  @override
  String get searchTasksOrNotes => 'Rechercher des tâches ou des notes';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get filterAll => 'Tout';

  @override
  String get clearCategoryFilter => 'Effacer le filtre de catégorie';

  @override
  String get taskAdded => 'Ajouté à votre liste.';

  @override
  String get taskUpdated => 'Tâche mise à jour.';

  @override
  String get taskDeleted => 'Tâche supprimée.';

  @override
  String get exitSelection => 'Quitter la sélection';

  @override
  String selectedCount(int count) {
    return 'Sélectionnées : $count';
  }

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String get deleteSelectedTasks => 'Supprimer les tâches sélectionnées';

  @override
  String deleteSelectedCount(int count) {
    return 'Supprimer ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'Supprimer les tâches ? ($count)';
  }

  @override
  String get deleteIrreversible => 'Cette action est irréversible.';

  @override
  String deletedTasksMessage(int count) {
    return 'Tâches supprimées : $count.';
  }

  @override
  String get allDoneToday => 'Tout pour aujourd\'hui est fait.';

  @override
  String get praiseCompleted => 'Terminé. Continuez à votre rythme.';

  @override
  String get praiseSmallStep => 'Ce petit pas compte.';

  @override
  String get praiseNiceWork => 'Beau travail. Gardez votre rythme.';

  @override
  String get praiseCrisp => 'Fait avec efficacité.';

  @override
  String get praiseProgress => 'Aujourd’hui a avancé un peu plus.';

  @override
  String get emptyFilteredTitle => 'Aucune tâche correspondante';

  @override
  String get emptyTodayTitle => 'La journée est légère';

  @override
  String get emptyUpcomingTitle => 'Rien n’est encore prévu';

  @override
  String get emptyAllTitle => 'Aucune tâche ouverte';

  @override
  String get emptyCompletedTitle => 'Aucune tâche terminée pour l\'instant';

  @override
  String get emptyFilteredDescription =>
      'Essayez un terme de recherche ou une catégorie différente.';

  @override
  String get emptyTodayDescription =>
      'Ajoutez une petite chose que vous voulez terminer aujourd\'hui.';

  @override
  String get emptyUpcomingDescription =>
      'Écrivez ce que vous voulez faire plus tard.';

  @override
  String get emptyAllDescription => 'Ajouter une nouvelle tâche.';

  @override
  String get emptyCompletedDescription =>
      'Vos tâches terminées apparaîtront ici.';

  @override
  String get clearFilters => 'Effacer les filtres';

  @override
  String get addTask => 'Ajouter une tâche';

  @override
  String get categoryInbox => 'Boîte de réception';

  @override
  String get categoryPersonal => 'Personnel';

  @override
  String get categoryWork => 'Travail';

  @override
  String get categoryHealth => 'Santé';

  @override
  String get categoryStudy => 'Étude';

  @override
  String get priorityLow => 'Priorité faible';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityHigh => 'Haute priorité';

  @override
  String get priorityBadge => 'Priorité';

  @override
  String overdueDate(String date) {
    return 'En retard · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'Chaque $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'Mensuel le jour $day';
  }

  @override
  String get editTask => 'Modifier la tâche';

  @override
  String get selectTask => 'Sélectionner la tâche';

  @override
  String get deselectTask => 'Désélectionner la tâche';

  @override
  String get markIncomplete => 'Marquer comme incomplet';

  @override
  String get completeTask => 'Terminer la tâche';

  @override
  String get addTaskHeading => 'Noter une petite chose';

  @override
  String get editTaskHeading => 'Modifier la tâche';

  @override
  String get addTaskSubtitle =>
      'Pas besoin de voir tout le chemin, seulement la prochaine étape.';

  @override
  String get editTaskSubtitle =>
      'Ajustez les détails à ce dont vous avez besoin maintenant.';

  @override
  String get taskTitleLabel => 'Que faut-il faire ?';

  @override
  String get taskTitleHint =>
      'Par exemple : organiser les notes de lecture de cette semaine';

  @override
  String get taskTitleValidation => 'Écrivez d\'abord une tâche.';

  @override
  String get taskNoteLabel => 'Notes (facultatif)';

  @override
  String get taskNoteHint => 'Laissez un peu de contexte à votre futur vous';

  @override
  String get taskCategoryField => 'Catégorie';

  @override
  String get taskPriorityField => 'Priorité';

  @override
  String get deleteTaskTooltip => 'Supprimer la tâche';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get addToTodo => 'Ajouter à la liste';

  @override
  String get scheduleAndRepeat => 'Planifier et répéter';

  @override
  String get repeatNone => 'Ne se répète pas';

  @override
  String get repeatWeekly => 'Hebdomadaire';

  @override
  String get repeatMonthly => 'Mensuel';

  @override
  String get noDueDate => 'Pas de date';

  @override
  String get dueToday => 'Aujourd\'hui';

  @override
  String get dueTomorrow => 'Demain';

  @override
  String get selectDate => 'Choisir une date';

  @override
  String nextOccurrence(String date) {
    return 'Suivant : $date';
  }

  @override
  String get weekdayField => 'Jour de la semaine';

  @override
  String get dayOfMonthField => 'Jour du mois';

  @override
  String dayOfMonthOption(int day) {
    return 'Jour $day';
  }

  @override
  String get monthlyFallback =>
      'Si ce jour n\'existe pas, la tâche est déplacée au dernier jour du mois.';

  @override
  String get chooseTaskDate => 'Choisir la date de la tâche';

  @override
  String get deleteTaskTitle => 'Supprimer cette tâche ?';

  @override
  String get deleteTaskContent =>
      'Cela ne peut pas être annulé. Vos autres progrès ne sont pas affectés.';

  @override
  String get keepTask => 'Conserver';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsIntro => 'Adaptez Every ToDo à votre rythme.';

  @override
  String get appearance => 'Apparence';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Système';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'Mouvement et retour';

  @override
  String get quickMode => 'Mode rapide';

  @override
  String get quickModeDescription =>
      'Conservez seulement les animations de coche, de changement et les retours brefs.';

  @override
  String get haptics => 'Haptique';

  @override
  String get hapticsDescription =>
      'Vibration légère lorsque vous terminez une tâche sur les appareils compatibles.';

  @override
  String get quickMotionStatus =>
      'Le mouvement rapide MD3E est activé : les retours restent précis tandis que les complétions restent satisfaisantes.';

  @override
  String get fullMotionStatus =>
      'Le mouvement complet MD3E est activé : ressorts, confettis et retour de célébration apparaissent ensemble.';

  @override
  String get platforms => 'Multi-plateforme';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'Un même cœur Flutter et une interface adaptative.';

  @override
  String get webPlatformDescription =>
      'Les tâches sont stockées dans le localStorage du navigateur sans serveur backend.';

  @override
  String get harmonyPlatformDescription =>
      'Connecté via la chaîne d\'outils Flutter OHOS sans modifier le noyau.';

  @override
  String get adapterBadge => 'Adaptateur';

  @override
  String get navigation => 'Vues';

  @override
  String get watchTitle => 'Objets connectés';

  @override
  String get watchDescription =>
      'Interface adaptative pour montre avec commandes plus grandes et actions rapides.';

  @override
  String get yesterday => 'Hier';

  @override
  String daysFromNow(int count) {
    return 'Dans $count jours';
  }

  @override
  String daysAgo(int count) {
    return 'Il y a $count jours';
  }

  @override
  String get storageSaveFailed =>
      'Impossible d’enregistrer les modifications. Vos tâches restent dans cette session ; vérifiez le stockage et réessayez.';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get storageLoadFailed =>
      'Impossible de lire les tâches enregistrées. Les données d’origine ont été conservées pour la récupération.';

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
  String get reminders => 'Rappels';

  @override
  String get notificationsEnabled => 'Activer les rappels';

  @override
  String get notificationsDescription =>
      'Notifications système sur mobile et alertes dans l’application sur ordinateur.';

  @override
  String get notificationLeadTime => 'Prévenir à l’avance';

  @override
  String get notificationLeadDescription =>
      'Détermine combien de temps avant l’heure prévue le rappel doit apparaître.';

  @override
  String get notificationPermissionFailed =>
      'L’autorisation de notification n’a pas été accordée. Les rappels risquent de ne pas arriver.';

  @override
  String get dueTime => 'Heure';

  @override
  String get clearDueTime => 'Effacer l’heure';

  @override
  String get estimatedDuration => 'Durée estimée';

  @override
  String get minutesUnit => 'min';

  @override
  String reminderMinutes(int minutes) {
    return 'Durée estimée : $minutes min';
  }

  @override
  String get urgentTask => 'Tâche urgente';

  @override
  String get urgentTaskDescription =>
      'Les tâches de haute priorité utilisent des rappels urgents, notamment la prise de contrôle par accessibilité Android et les alertes plein écran sur ordinateur.';

  @override
  String get enableAccessibility =>
      'Activer la prise de contrôle par accessibilité';

  @override
  String get accessibilityEnabled =>
      'Prise de contrôle par accessibilité activée';

  @override
  String get urgentAccessibilityDescription =>
      'Permet à Every ToDo d’ouvrir automatiquement les rappels urgents. Réservé aux tâches urgentes.';

  @override
  String get urgentTakeoverTitle => 'Tâche urgente';

  @override
  String get reminderOpen => 'Voir la tâche';

  @override
  String get reminderLater => 'Plus tard';

  @override
  String get startNow => 'Commencer maintenant';

  @override
  String get deviceMismatchTitle => 'Type de périphérique incompatible';

  @override
  String get deviceMismatchPhoneBuild =>
      'Cette version est destinée aux téléphones et aux tablettes et ne peut pas être exécutée sur une montre. Installez la version Wear OS pour montre.';

  @override
  String get deviceMismatchWatchBuild =>
      'Cette version est destinée aux montres Wear OS et ne peut pas être exécutée sur cet appareil. Installez la version standard adaptée à votre plateforme.';
}
