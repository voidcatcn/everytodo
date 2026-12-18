// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'Every little thing counts.';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionClose => 'Close';

  @override
  String get actionUndo => 'Undo';

  @override
  String get actionConfirm => 'Confirm';

  @override
  String get navToday => 'Today';

  @override
  String get navUpcoming => 'Upcoming';

  @override
  String get navAll => 'All';

  @override
  String get navCompleted => 'Completed';

  @override
  String get navSettings => 'Settings';

  @override
  String get tasksTodayTitle => 'Today\'s tasks';

  @override
  String get tasksUpcomingTitle => 'Upcoming tasks';

  @override
  String get tasksAllTitle => 'All tasks';

  @override
  String get tasksCompletedTitle => 'Completed tasks';

  @override
  String get filteredResults => 'Filtered results';

  @override
  String resultCount(int count) {
    return 'Results: $count';
  }

  @override
  String get noScheduleToday => 'Nothing scheduled for today';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total complete · $streak-day streak';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'Scheduled: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'Open: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'Completed: $count';
  }

  @override
  String get searchTasks => 'Search tasks';

  @override
  String get collapseSearch => 'Close search';

  @override
  String get newTask => 'New task';

  @override
  String get filterTasks => 'Filter tasks';

  @override
  String get collapseFilters => 'Close filters';

  @override
  String get moreActions => 'More actions';

  @override
  String get batchSelect => 'Select multiple';

  @override
  String get searchTasksOrNotes => 'Search tasks or notes';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get filterAll => 'All';

  @override
  String get clearCategoryFilter => 'Clear category filter';

  @override
  String get taskAdded => 'Added to your list.';

  @override
  String get taskUpdated => 'Task updated.';

  @override
  String get taskDeleted => 'Task deleted.';

  @override
  String get exitSelection => 'Exit selection';

  @override
  String selectedCount(int count) {
    return 'Selected: $count';
  }

  @override
  String get selectAll => 'Select all';

  @override
  String get deleteSelectedTasks => 'Delete selected tasks';

  @override
  String deleteSelectedCount(int count) {
    return 'Delete ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'Delete tasks? ($count)';
  }

  @override
  String get deleteIrreversible => 'This cannot be undone.';

  @override
  String deletedTasksMessage(int count) {
    return 'Deleted tasks: $count.';
  }

  @override
  String get allDoneToday => 'Everything for today is done.';

  @override
  String get praiseCompleted => 'Done. Keep going at your own pace.';

  @override
  String get praiseSmallStep => 'That small step counts.';

  @override
  String get praiseNiceWork => 'Nice work. Keep your rhythm.';

  @override
  String get praiseCrisp => 'Cleanly done.';

  @override
  String get praiseProgress => 'Today moved forward a little more.';

  @override
  String get emptyFilteredTitle => 'No matching tasks';

  @override
  String get emptyTodayTitle => 'Today feels light';

  @override
  String get emptyUpcomingTitle => 'Nothing coming up yet';

  @override
  String get emptyAllTitle => 'No open tasks';

  @override
  String get emptyCompletedTitle => 'No completed tasks yet';

  @override
  String get emptyFilteredDescription =>
      'Try a different search term or category.';

  @override
  String get emptyTodayDescription =>
      'Add one small thing you want to finish today.';

  @override
  String get emptyUpcomingDescription =>
      'Write down what you want to do later.';

  @override
  String get emptyAllDescription => 'Add a new task.';

  @override
  String get emptyCompletedDescription =>
      'Your completed tasks will appear here.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get addTask => 'Add task';

  @override
  String get categoryInbox => 'Inbox';

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get categoryWork => 'Work';

  @override
  String get categoryHealth => 'Health';

  @override
  String get categoryStudy => 'Study';

  @override
  String get priorityLow => 'Low priority';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityHigh => 'High priority';

  @override
  String get priorityBadge => 'Priority';

  @override
  String overdueDate(String date) {
    return 'Overdue · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'Every $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'Monthly on day $day';
  }

  @override
  String get editTask => 'Edit task';

  @override
  String get selectTask => 'Select task';

  @override
  String get deselectTask => 'Deselect task';

  @override
  String get markIncomplete => 'Mark as incomplete';

  @override
  String get completeTask => 'Complete task';

  @override
  String get addTaskHeading => 'Capture a small thing';

  @override
  String get editTaskHeading => 'Edit task';

  @override
  String get addTaskSubtitle =>
      'You do not need the whole path, just the next step.';

  @override
  String get editTaskSubtitle => 'Adjust the details to fit what you need now.';

  @override
  String get taskTitleLabel => 'What needs doing?';

  @override
  String get taskTitleHint =>
      'For example: organize this week\'s reading notes';

  @override
  String get taskTitleValidation => 'Write down a task first.';

  @override
  String get taskNoteLabel => 'Notes (optional)';

  @override
  String get taskNoteHint => 'Leave a little context for your future self';

  @override
  String get taskCategoryField => 'Category';

  @override
  String get taskPriorityField => 'Priority';

  @override
  String get deleteTaskTooltip => 'Delete task';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get addToTodo => 'Add to list';

  @override
  String get scheduleAndRepeat => 'Schedule and repeat';

  @override
  String get repeatNone => 'Does not repeat';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get noDueDate => 'No date';

  @override
  String get dueToday => 'Today';

  @override
  String get dueTomorrow => 'Tomorrow';

  @override
  String get selectDate => 'Select date';

  @override
  String nextOccurrence(String date) {
    return 'Next: $date';
  }

  @override
  String get weekdayField => 'Day of week';

  @override
  String get dayOfMonthField => 'Day of month';

  @override
  String dayOfMonthOption(int day) {
    return 'Day $day';
  }

  @override
  String get monthlyFallback =>
      'If that day does not exist, the task moves to the last day of the month.';

  @override
  String get chooseTaskDate => 'Choose task date';

  @override
  String get deleteTaskTitle => 'Delete this task?';

  @override
  String get deleteTaskContent =>
      'This cannot be undone. Your other progress is not affected.';

  @override
  String get keepTask => 'Keep';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsIntro => 'Tune Every ToDo to your rhythm.';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'Motion and feedback';

  @override
  String get quickMode => 'Quick mode';

  @override
  String get quickModeDescription =>
      'Keep only check, switch, and brief feedback motion.';

  @override
  String get haptics => 'Haptics';

  @override
  String get hapticsDescription =>
      'Give a gentle vibration when completing a task on supported devices.';

  @override
  String get quickMotionStatus =>
      'MD3E quick motion is on: feedback stays crisp while completions remain satisfying.';

  @override
  String get fullMotionStatus =>
      'Full MD3E motion is on: springs, confetti, and celebration feedback appear together.';

  @override
  String get platforms => 'Cross-platform';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'One Flutter business core and one responsive interface.';

  @override
  String get webPlatformDescription =>
      'Tasks are stored in browser localStorage with no backend server.';

  @override
  String get harmonyPlatformDescription =>
      'Connected through the Flutter OHOS toolchain without changing the core.';

  @override
  String get adapterBadge => 'Adapter';

  @override
  String get navigation => 'Views';

  @override
  String get watchTitle => 'Wearables';

  @override
  String get watchDescription =>
      'Watch-ready adaptive layout with larger controls and quick task actions.';

  @override
  String get yesterday => 'Yesterday';

  @override
  String daysFromNow(int count) {
    return 'In $count days';
  }

  @override
  String daysAgo(int count) {
    return '$count days ago';
  }

  @override
  String get storageSaveFailed =>
      'Could not save changes. Your tasks are still in this session; check storage and retry.';

  @override
  String get actionRetry => 'Retry';

  @override
  String get storageLoadFailed =>
      'Saved tasks could not be read. The original data was preserved for recovery.';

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
  String get reminders => 'Reminders';

  @override
  String get notificationsEnabled => 'Enable reminders';

  @override
  String get notificationsDescription =>
      'Use system notifications on mobile and in-app alerts on desktop.';

  @override
  String get notificationLeadTime => 'Notify ahead';

  @override
  String get notificationLeadDescription =>
      'Controls how early a reminder appears before the planned task time.';

  @override
  String get notificationPermissionFailed =>
      'Notification permission was not granted. Reminders may not be delivered.';

  @override
  String get dueTime => 'Time';

  @override
  String get clearDueTime => 'Clear time';

  @override
  String get estimatedDuration => 'Estimated time';

  @override
  String get minutesUnit => 'min';

  @override
  String reminderMinutes(int minutes) {
    return 'Estimated $minutes min';
  }

  @override
  String get urgentTask => 'Urgent task';

  @override
  String get urgentTaskDescription =>
      'High-priority tasks use urgent reminders, including Android accessibility takeover and full-screen desktop alerts.';

  @override
  String get enableAccessibility => 'Enable accessibility takeover';

  @override
  String get accessibilityEnabled => 'Accessibility takeover enabled';

  @override
  String get urgentAccessibilityDescription =>
      'Allows Every ToDo to open urgent reminders automatically. Only urgent tasks use this.';

  @override
  String get urgentTakeoverTitle => 'Urgent task';

  @override
  String get reminderOpen => 'View task';

  @override
  String get reminderLater => 'Later';

  @override
  String get startNow => 'Start now';

  @override
  String get deviceMismatchTitle => 'Device type mismatch';

  @override
  String get deviceMismatchPhoneBuild =>
      'This build is for phones and tablets and cannot run on a watch. Install the Wear OS watch build.';

  @override
  String get deviceMismatchWatchBuild =>
      'This is the Wear OS watch build and cannot run on this device. Install the standard build for your platform.';
}
