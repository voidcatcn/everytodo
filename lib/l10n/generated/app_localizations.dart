import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Every ToDo'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Every little thing counts.'**
  String get appTagline;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get actionUndo;

  /// No description provided for @actionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get actionConfirm;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get navUpcoming;

  /// No description provided for @navAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get navAll;

  /// No description provided for @navCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get navCompleted;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @tasksTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s tasks'**
  String get tasksTodayTitle;

  /// No description provided for @tasksUpcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming tasks'**
  String get tasksUpcomingTitle;

  /// No description provided for @tasksAllTitle.
  ///
  /// In en, this message translates to:
  /// **'All tasks'**
  String get tasksAllTitle;

  /// No description provided for @tasksCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'Completed tasks'**
  String get tasksCompletedTitle;

  /// No description provided for @filteredResults.
  ///
  /// In en, this message translates to:
  /// **'Filtered results'**
  String get filteredResults;

  /// Number of tasks matching the active filters
  ///
  /// In en, this message translates to:
  /// **'Results: {count}'**
  String resultCount(int count);

  /// No description provided for @noScheduleToday.
  ///
  /// In en, this message translates to:
  /// **'Nothing scheduled for today'**
  String get noScheduleToday;

  /// No description provided for @todayProgressSummary.
  ///
  /// In en, this message translates to:
  /// **'{completed}/{total} complete · {streak}-day streak'**
  String todayProgressSummary(int completed, int total, int streak);

  /// No description provided for @upcomingScheduledCount.
  ///
  /// In en, this message translates to:
  /// **'Scheduled: {count}'**
  String upcomingScheduledCount(int count);

  /// No description provided for @openTaskCount.
  ///
  /// In en, this message translates to:
  /// **'Open: {count}'**
  String openTaskCount(int count);

  /// No description provided for @completedRecordCount.
  ///
  /// In en, this message translates to:
  /// **'Completed: {count}'**
  String completedRecordCount(int count);

  /// No description provided for @searchTasks.
  ///
  /// In en, this message translates to:
  /// **'Search tasks'**
  String get searchTasks;

  /// No description provided for @collapseSearch.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get collapseSearch;

  /// No description provided for @newTask.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get newTask;

  /// No description provided for @filterTasks.
  ///
  /// In en, this message translates to:
  /// **'Filter tasks'**
  String get filterTasks;

  /// No description provided for @collapseFilters.
  ///
  /// In en, this message translates to:
  /// **'Close filters'**
  String get collapseFilters;

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreActions;

  /// No description provided for @batchSelect.
  ///
  /// In en, this message translates to:
  /// **'Select multiple'**
  String get batchSelect;

  /// No description provided for @searchTasksOrNotes.
  ///
  /// In en, this message translates to:
  /// **'Search tasks or notes'**
  String get searchTasksOrNotes;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @clearCategoryFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear category filter'**
  String get clearCategoryFilter;

  /// No description provided for @taskAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to your list.'**
  String get taskAdded;

  /// No description provided for @taskUpdated.
  ///
  /// In en, this message translates to:
  /// **'Task updated.'**
  String get taskUpdated;

  /// No description provided for @taskDeleted.
  ///
  /// In en, this message translates to:
  /// **'Task deleted.'**
  String get taskDeleted;

  /// No description provided for @exitSelection.
  ///
  /// In en, this message translates to:
  /// **'Exit selection'**
  String get exitSelection;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'Selected: {count}'**
  String selectedCount(int count);

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAll;

  /// No description provided for @deleteSelectedTasks.
  ///
  /// In en, this message translates to:
  /// **'Delete selected tasks'**
  String get deleteSelectedTasks;

  /// No description provided for @deleteSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'Delete ({count})'**
  String deleteSelectedCount(int count);

  /// Confirmation title for deleting selected tasks
  ///
  /// In en, this message translates to:
  /// **'Delete tasks? ({count})'**
  String deleteTasksTitle(int count);

  /// No description provided for @deleteIrreversible.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get deleteIrreversible;

  /// No description provided for @deletedTasksMessage.
  ///
  /// In en, this message translates to:
  /// **'Deleted tasks: {count}.'**
  String deletedTasksMessage(int count);

  /// No description provided for @allDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Everything for today is done.'**
  String get allDoneToday;

  /// No description provided for @praiseCompleted.
  ///
  /// In en, this message translates to:
  /// **'Done. Keep going at your own pace.'**
  String get praiseCompleted;

  /// No description provided for @praiseSmallStep.
  ///
  /// In en, this message translates to:
  /// **'That small step counts.'**
  String get praiseSmallStep;

  /// No description provided for @praiseNiceWork.
  ///
  /// In en, this message translates to:
  /// **'Nice work. Keep your rhythm.'**
  String get praiseNiceWork;

  /// No description provided for @praiseCrisp.
  ///
  /// In en, this message translates to:
  /// **'Cleanly done.'**
  String get praiseCrisp;

  /// No description provided for @praiseProgress.
  ///
  /// In en, this message translates to:
  /// **'Today moved forward a little more.'**
  String get praiseProgress;

  /// No description provided for @emptyFilteredTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching tasks'**
  String get emptyFilteredTitle;

  /// No description provided for @emptyTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today feels light'**
  String get emptyTodayTitle;

  /// No description provided for @emptyUpcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing coming up yet'**
  String get emptyUpcomingTitle;

  /// No description provided for @emptyAllTitle.
  ///
  /// In en, this message translates to:
  /// **'No open tasks'**
  String get emptyAllTitle;

  /// No description provided for @emptyCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'No completed tasks yet'**
  String get emptyCompletedTitle;

  /// No description provided for @emptyFilteredDescription.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term or category.'**
  String get emptyFilteredDescription;

  /// No description provided for @emptyTodayDescription.
  ///
  /// In en, this message translates to:
  /// **'Add one small thing you want to finish today.'**
  String get emptyTodayDescription;

  /// No description provided for @emptyUpcomingDescription.
  ///
  /// In en, this message translates to:
  /// **'Write down what you want to do later.'**
  String get emptyUpcomingDescription;

  /// No description provided for @emptyAllDescription.
  ///
  /// In en, this message translates to:
  /// **'Add a new task.'**
  String get emptyAllDescription;

  /// No description provided for @emptyCompletedDescription.
  ///
  /// In en, this message translates to:
  /// **'Your completed tasks will appear here.'**
  String get emptyCompletedDescription;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @addTask.
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get addTask;

  /// No description provided for @categoryInbox.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get categoryInbox;

  /// No description provided for @categoryPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get categoryPersonal;

  /// No description provided for @categoryWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get categoryWork;

  /// No description provided for @categoryHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get categoryHealth;

  /// No description provided for @categoryStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get categoryStudy;

  /// No description provided for @priorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low priority'**
  String get priorityLow;

  /// No description provided for @priorityNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get priorityNormal;

  /// No description provided for @priorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High priority'**
  String get priorityHigh;

  /// No description provided for @priorityBadge.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priorityBadge;

  /// No description provided for @overdueDate.
  ///
  /// In en, this message translates to:
  /// **'Overdue · {date}'**
  String overdueDate(String date);

  /// No description provided for @recurrenceWeekly.
  ///
  /// In en, this message translates to:
  /// **'Every {weekday}'**
  String recurrenceWeekly(String weekday);

  /// No description provided for @recurrenceMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly on day {day}'**
  String recurrenceMonthly(int day);

  /// No description provided for @editTask.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get editTask;

  /// No description provided for @selectTask.
  ///
  /// In en, this message translates to:
  /// **'Select task'**
  String get selectTask;

  /// No description provided for @deselectTask.
  ///
  /// In en, this message translates to:
  /// **'Deselect task'**
  String get deselectTask;

  /// No description provided for @markIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as incomplete'**
  String get markIncomplete;

  /// No description provided for @completeTask.
  ///
  /// In en, this message translates to:
  /// **'Complete task'**
  String get completeTask;

  /// No description provided for @addTaskHeading.
  ///
  /// In en, this message translates to:
  /// **'Capture a small thing'**
  String get addTaskHeading;

  /// No description provided for @editTaskHeading.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get editTaskHeading;

  /// No description provided for @addTaskSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You do not need the whole path, just the next step.'**
  String get addTaskSubtitle;

  /// No description provided for @editTaskSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust the details to fit what you need now.'**
  String get editTaskSubtitle;

  /// No description provided for @taskTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'What needs doing?'**
  String get taskTitleLabel;

  /// No description provided for @taskTitleHint.
  ///
  /// In en, this message translates to:
  /// **'For example: organize this week\'s reading notes'**
  String get taskTitleHint;

  /// No description provided for @taskTitleValidation.
  ///
  /// In en, this message translates to:
  /// **'Write down a task first.'**
  String get taskTitleValidation;

  /// No description provided for @taskNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get taskNoteLabel;

  /// No description provided for @taskNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Leave a little context for your future self'**
  String get taskNoteHint;

  /// No description provided for @taskCategoryField.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get taskCategoryField;

  /// No description provided for @taskPriorityField.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get taskPriorityField;

  /// No description provided for @deleteTaskTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete task'**
  String get deleteTaskTooltip;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @addToTodo.
  ///
  /// In en, this message translates to:
  /// **'Add to list'**
  String get addToTodo;

  /// No description provided for @scheduleAndRepeat.
  ///
  /// In en, this message translates to:
  /// **'Schedule and repeat'**
  String get scheduleAndRepeat;

  /// No description provided for @repeatNone.
  ///
  /// In en, this message translates to:
  /// **'Does not repeat'**
  String get repeatNone;

  /// No description provided for @repeatWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get repeatWeekly;

  /// No description provided for @repeatMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get repeatMonthly;

  /// No description provided for @noDueDate.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get noDueDate;

  /// No description provided for @dueToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dueToday;

  /// No description provided for @dueTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get dueTomorrow;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDate;

  /// No description provided for @nextOccurrence.
  ///
  /// In en, this message translates to:
  /// **'Next: {date}'**
  String nextOccurrence(String date);

  /// No description provided for @weekdayField.
  ///
  /// In en, this message translates to:
  /// **'Day of week'**
  String get weekdayField;

  /// No description provided for @dayOfMonthField.
  ///
  /// In en, this message translates to:
  /// **'Day of month'**
  String get dayOfMonthField;

  /// No description provided for @dayOfMonthOption.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String dayOfMonthOption(int day);

  /// No description provided for @monthlyFallback.
  ///
  /// In en, this message translates to:
  /// **'If that day does not exist, the task moves to the last day of the month.'**
  String get monthlyFallback;

  /// No description provided for @chooseTaskDate.
  ///
  /// In en, this message translates to:
  /// **'Choose task date'**
  String get chooseTaskDate;

  /// No description provided for @deleteTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this task?'**
  String get deleteTaskTitle;

  /// No description provided for @deleteTaskContent.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Your other progress is not affected.'**
  String get deleteTaskContent;

  /// No description provided for @keepTask.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get keepTask;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsIntro.
  ///
  /// In en, this message translates to:
  /// **'Tune Every ToDo to your rhythm.'**
  String get settingsIntro;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageChinese.
  ///
  /// In en, this message translates to:
  /// **'简体中文'**
  String get languageChinese;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @motionAndFeedback.
  ///
  /// In en, this message translates to:
  /// **'Motion and feedback'**
  String get motionAndFeedback;

  /// No description provided for @quickMode.
  ///
  /// In en, this message translates to:
  /// **'Quick mode'**
  String get quickMode;

  /// No description provided for @quickModeDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep only check, switch, and brief feedback motion.'**
  String get quickModeDescription;

  /// No description provided for @haptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get haptics;

  /// No description provided for @hapticsDescription.
  ///
  /// In en, this message translates to:
  /// **'Give a gentle vibration when completing a task on supported devices.'**
  String get hapticsDescription;

  /// No description provided for @quickMotionStatus.
  ///
  /// In en, this message translates to:
  /// **'MD3E quick motion is on: feedback stays crisp while completions remain satisfying.'**
  String get quickMotionStatus;

  /// No description provided for @fullMotionStatus.
  ///
  /// In en, this message translates to:
  /// **'Full MD3E motion is on: springs, confetti, and celebration feedback appear together.'**
  String get fullMotionStatus;

  /// No description provided for @platforms.
  ///
  /// In en, this message translates to:
  /// **'Cross-platform'**
  String get platforms;

  /// No description provided for @sharedPlatformsTitle.
  ///
  /// In en, this message translates to:
  /// **'Android · iOS · macOS · Linux · Windows'**
  String get sharedPlatformsTitle;

  /// No description provided for @sharedPlatformsDescription.
  ///
  /// In en, this message translates to:
  /// **'One Flutter business core and one responsive interface.'**
  String get sharedPlatformsDescription;

  /// No description provided for @webPlatformDescription.
  ///
  /// In en, this message translates to:
  /// **'Tasks are stored in browser localStorage with no backend server.'**
  String get webPlatformDescription;

  /// No description provided for @harmonyPlatformDescription.
  ///
  /// In en, this message translates to:
  /// **'Connected through the Flutter OHOS toolchain without changing the core.'**
  String get harmonyPlatformDescription;

  /// No description provided for @adapterBadge.
  ///
  /// In en, this message translates to:
  /// **'Adapter'**
  String get adapterBadge;

  /// No description provided for @navigation.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get navigation;

  /// No description provided for @watchTitle.
  ///
  /// In en, this message translates to:
  /// **'Wearables'**
  String get watchTitle;

  /// No description provided for @watchDescription.
  ///
  /// In en, this message translates to:
  /// **'Watch-ready adaptive layout with larger controls and quick task actions.'**
  String get watchDescription;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @daysFromNow.
  ///
  /// In en, this message translates to:
  /// **'In {count} days'**
  String daysFromNow(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String daysAgo(int count);

  /// No description provided for @storageSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save changes. Your tasks are still in this session; check storage and retry.'**
  String get storageSaveFailed;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @storageLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Saved tasks could not be read. The original data was preserved for recovery.'**
  String get storageLoadFailed;

  /// No description provided for @languageChineseTraditional.
  ///
  /// In en, this message translates to:
  /// **'繁體中文'**
  String get languageChineseTraditional;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageHindi;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languagePortuguese.
  ///
  /// In en, this message translates to:
  /// **'Português'**
  String get languagePortuguese;

  /// No description provided for @languageRussian.
  ///
  /// In en, this message translates to:
  /// **'Русский'**
  String get languageRussian;

  /// No description provided for @languageJapanese.
  ///
  /// In en, this message translates to:
  /// **'日本語'**
  String get languageJapanese;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageGerman.
  ///
  /// In en, this message translates to:
  /// **'Deutsch'**
  String get languageGerman;

  /// No description provided for @languageKorean.
  ///
  /// In en, this message translates to:
  /// **'한국어'**
  String get languageKorean;

  /// No description provided for @languageItalian.
  ///
  /// In en, this message translates to:
  /// **'Italiano'**
  String get languageItalian;

  /// No description provided for @languageTurkish.
  ///
  /// In en, this message translates to:
  /// **'Türkçe'**
  String get languageTurkish;

  /// No description provided for @languageIndonesian.
  ///
  /// In en, this message translates to:
  /// **'Bahasa Indonesia'**
  String get languageIndonesian;

  /// No description provided for @languageVietnamese.
  ///
  /// In en, this message translates to:
  /// **'Tiếng Việt'**
  String get languageVietnamese;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @notificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable reminders'**
  String get notificationsEnabled;

  /// No description provided for @notificationsDescription.
  ///
  /// In en, this message translates to:
  /// **'Use system notifications on mobile and in-app alerts on desktop.'**
  String get notificationsDescription;

  /// No description provided for @notificationLeadTime.
  ///
  /// In en, this message translates to:
  /// **'Notify ahead'**
  String get notificationLeadTime;

  /// No description provided for @notificationLeadDescription.
  ///
  /// In en, this message translates to:
  /// **'Controls how early a reminder appears before the planned task time.'**
  String get notificationLeadDescription;

  /// No description provided for @notificationPermissionFailed.
  ///
  /// In en, this message translates to:
  /// **'Notification permission was not granted. Reminders may not be delivered.'**
  String get notificationPermissionFailed;

  /// No description provided for @dueTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get dueTime;

  /// No description provided for @clearDueTime.
  ///
  /// In en, this message translates to:
  /// **'Clear time'**
  String get clearDueTime;

  /// No description provided for @estimatedDuration.
  ///
  /// In en, this message translates to:
  /// **'Estimated time'**
  String get estimatedDuration;

  /// No description provided for @minutesUnit.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesUnit;

  /// No description provided for @reminderMinutes.
  ///
  /// In en, this message translates to:
  /// **'Estimated {minutes} min'**
  String reminderMinutes(int minutes);

  /// No description provided for @urgentTask.
  ///
  /// In en, this message translates to:
  /// **'Urgent task'**
  String get urgentTask;

  /// No description provided for @urgentTaskDescription.
  ///
  /// In en, this message translates to:
  /// **'High-priority tasks use urgent reminders, including Android accessibility takeover and full-screen desktop alerts.'**
  String get urgentTaskDescription;

  /// No description provided for @enableAccessibility.
  ///
  /// In en, this message translates to:
  /// **'Enable accessibility takeover'**
  String get enableAccessibility;

  /// No description provided for @accessibilityEnabled.
  ///
  /// In en, this message translates to:
  /// **'Accessibility takeover enabled'**
  String get accessibilityEnabled;

  /// No description provided for @urgentAccessibilityDescription.
  ///
  /// In en, this message translates to:
  /// **'Allows Every ToDo to open urgent reminders automatically. Only urgent tasks use this.'**
  String get urgentAccessibilityDescription;

  /// No description provided for @urgentTakeoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Urgent task'**
  String get urgentTakeoverTitle;

  /// No description provided for @reminderOpen.
  ///
  /// In en, this message translates to:
  /// **'View task'**
  String get reminderOpen;

  /// No description provided for @reminderLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get reminderLater;

  /// No description provided for @startNow.
  ///
  /// In en, this message translates to:
  /// **'Start now'**
  String get startNow;

  /// No description provided for @deviceMismatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Device type mismatch'**
  String get deviceMismatchTitle;

  /// No description provided for @deviceMismatchPhoneBuild.
  ///
  /// In en, this message translates to:
  /// **'This build is for phones and tablets and cannot run on a watch. Install the Wear OS watch build.'**
  String get deviceMismatchPhoneBuild;

  /// No description provided for @deviceMismatchWatchBuild.
  ///
  /// In en, this message translates to:
  /// **'This is the Wear OS watch build and cannot run on this device. Install the standard build for your platform.'**
  String get deviceMismatchWatchBuild;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'pt',
    'ru',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
