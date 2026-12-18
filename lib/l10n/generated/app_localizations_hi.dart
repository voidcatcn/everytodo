// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'हर छोटी चीज़ मायने रखती है।';

  @override
  String get actionCancel => 'रद्द करें';

  @override
  String get actionDelete => 'हटाएँ';

  @override
  String get actionClose => 'बंद करें';

  @override
  String get actionUndo => 'पूर्ववत करें';

  @override
  String get actionConfirm => 'पुष्टि करें';

  @override
  String get navToday => 'आज';

  @override
  String get navUpcoming => 'आगामी';

  @override
  String get navAll => 'सभी';

  @override
  String get navCompleted => 'पूर्ण';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get tasksTodayTitle => 'आज के कार्य';

  @override
  String get tasksUpcomingTitle => 'आगामी कार्य';

  @override
  String get tasksAllTitle => 'सभी कार्य';

  @override
  String get tasksCompletedTitle => 'पूर्ण किए गए कार्य';

  @override
  String get filteredResults => 'फ़िल्टर किए गए परिणाम';

  @override
  String resultCount(int count) {
    return 'परिणाम: $count';
  }

  @override
  String get noScheduleToday => 'आज के लिए कोई तय समय नहीं';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total पूरे · लगातार $streak दिन';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'निर्धारित: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'बाकी: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'पूरे: $count';
  }

  @override
  String get searchTasks => 'कार्य खोजें';

  @override
  String get collapseSearch => 'खोज बंद करें';

  @override
  String get newTask => 'नया कार्य';

  @override
  String get filterTasks => 'कार्य फ़िल्टर करें';

  @override
  String get collapseFilters => 'फ़िल्टर बंद करें';

  @override
  String get moreActions => 'अधिक क्रियाएं';

  @override
  String get batchSelect => 'एकाधिक चुनें';

  @override
  String get searchTasksOrNotes => 'कार्य या नोट्स खोजें';

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String get filterAll => 'सभी';

  @override
  String get clearCategoryFilter => 'श्रेणी फ़िल्टर साफ़ करें';

  @override
  String get taskAdded => 'आपकी सूची में जोड़ा गया।';

  @override
  String get taskUpdated => 'कार्य अपडेट किया गया।';

  @override
  String get taskDeleted => 'कार्य हटा दिया गया।';

  @override
  String get exitSelection => 'चयन से बाहर निकलें';

  @override
  String selectedCount(int count) {
    return 'चयनित: $count';
  }

  @override
  String get selectAll => 'सभी का चयन करें';

  @override
  String get deleteSelectedTasks => 'चयनित कार्यों को हटाएँ';

  @override
  String deleteSelectedCount(int count) {
    return 'हटाएँ ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'कार्य हटाएँ? ($count)';
  }

  @override
  String get deleteIrreversible => 'इससे पूर्ववत नहीं किया जा सकता।';

  @override
  String deletedTasksMessage(int count) {
    return 'हटाए गए कार्य: $count।';
  }

  @override
  String get allDoneToday => 'आज के लिए सब कुछ पूरा हो गया।';

  @override
  String get praiseCompleted => 'पूरा। अपनी गति से जारी रखें।';

  @override
  String get praiseSmallStep => 'वो छोटा कदम भी मायने रखता है।';

  @override
  String get praiseNiceWork => 'अच्छा काम। अपनी लय बनाए रखें।';

  @override
  String get praiseCrisp => 'बहुत साफ़ तरीके से पूरा किया।';

  @override
  String get praiseProgress => 'आज थोड़ा आगे बढ़ा।';

  @override
  String get emptyFilteredTitle => 'कोई मेल खाने वाला कार्य नहीं';

  @override
  String get emptyTodayTitle => 'आज हल्का महसूस हो रहा है';

  @override
  String get emptyUpcomingTitle => 'अभी आगे कुछ तय नहीं है';

  @override
  String get emptyAllTitle => 'कोई खुला काम नहीं है';

  @override
  String get emptyCompletedTitle => 'अभी तक कोई पूरा काम नहीं हुआ है';

  @override
  String get emptyFilteredDescription =>
      'किसी अलग खोज शब्द या श्रेणी को आज़माएँ।';

  @override
  String get emptyTodayDescription =>
      'आज पूरा करना चाहते हैं, एक छोटी सी चीज़ जोड़ें।';

  @override
  String get emptyUpcomingDescription => 'बाद में क्या करना है, उसे लिखें।';

  @override
  String get emptyAllDescription => 'एक नया कार्य जोड़ें।';

  @override
  String get emptyCompletedDescription =>
      'आपके पूर्ण किए गए कार्य यहाँ दिखाई देंगे।';

  @override
  String get clearFilters => 'फ़िल्टर साफ़ करें';

  @override
  String get addTask => 'कार्य जोड़ें';

  @override
  String get categoryInbox => 'इनबॉक्स';

  @override
  String get categoryPersonal => 'निजी';

  @override
  String get categoryWork => 'कार्य';

  @override
  String get categoryHealth => 'स्वास्थ्य';

  @override
  String get categoryStudy => 'अध्ययन';

  @override
  String get priorityLow => 'कम प्राथमिकता';

  @override
  String get priorityNormal => 'सामान्य';

  @override
  String get priorityHigh => 'उच्च प्राथमिकता';

  @override
  String get priorityBadge => 'प्राथमिकता';

  @override
  String overdueDate(String date) {
    return 'अवशिष्ट · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'हर $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return '$day के दिन मासिक';
  }

  @override
  String get editTask => 'कार्य संपादित करें';

  @override
  String get selectTask => 'कार्य चुनें';

  @override
  String get deselectTask => 'कार्य चयन रद्द करें';

  @override
  String get markIncomplete => 'अधूरा के रूप में चिह्नित करें';

  @override
  String get completeTask => 'कार्य पूरा करें';

  @override
  String get addTaskHeading => 'छोटी बात दर्ज करें';

  @override
  String get editTaskHeading => 'कार्य संपादित करें';

  @override
  String get addTaskSubtitle =>
      'पूरा रास्ता सोचने की ज़रूरत नहीं, बस अगला कदम काफ़ी है।';

  @override
  String get editTaskSubtitle => 'अभी जो चाहिए उसके हिसाब से जानकारी बदलें।';

  @override
  String get taskTitleLabel => 'क्या करना है?';

  @override
  String get taskTitleHint =>
      'उदाहरण के लिए: इस सप्ताह के पढ़ने के नोट्स को व्यवस्थित करें';

  @override
  String get taskTitleValidation => 'सबसे पहले एक कार्य लिखें।';

  @override
  String get taskNoteLabel => 'नोट्स (वैकल्पिक)';

  @override
  String get taskNoteHint => 'अपने भविष्य के लिए थोड़ी संदर्भ छोड़ें';

  @override
  String get taskCategoryField => 'श्रेणी';

  @override
  String get taskPriorityField => 'प्राथमिकता';

  @override
  String get deleteTaskTooltip => 'कार्य हटाएँ';

  @override
  String get saveChanges => 'बदलाव सहेजें';

  @override
  String get addToTodo => 'सूची में जोड़ें';

  @override
  String get scheduleAndRepeat => 'शेड्यूल और दोहराएँ';

  @override
  String get repeatNone => 'दोहराया नहीं जाता';

  @override
  String get repeatWeekly => 'साप्ताहिक';

  @override
  String get repeatMonthly => 'मासिक';

  @override
  String get noDueDate => 'कोई तिथि नहीं';

  @override
  String get dueToday => 'आज';

  @override
  String get dueTomorrow => 'कल';

  @override
  String get selectDate => 'तिथि चुनें';

  @override
  String nextOccurrence(String date) {
    return 'अगला: $date';
  }

  @override
  String get weekdayField => 'सप्ताह का दिन';

  @override
  String get dayOfMonthField => 'महीने का दिन';

  @override
  String dayOfMonthOption(int day) {
    return 'दिन $day';
  }

  @override
  String get monthlyFallback =>
      'यदि वह दिन मौजूद नहीं है, तो कार्य महीने के अंतिम दिन पर चले जाएगा।';

  @override
  String get chooseTaskDate => 'कार्य की तिथि चुनें';

  @override
  String get deleteTaskTitle => 'क्या आप इस कार्य को हटाना चाहते हैं?';

  @override
  String get deleteTaskContent =>
      'इससे पूर्ववर्ती कार्रवाई को पूर्ववत नहीं किया जा सकता। आपकी अन्य प्रगति प्रभावित नहीं होगी।';

  @override
  String get keepTask => 'रखें';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsIntro => 'Every ToDo को अपनी लय के अनुसार बनाएँ।';

  @override
  String get appearance => 'दिखावट';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'हल्का';

  @override
  String get themeDark => 'अंधेरा';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystem => 'सिस्टम';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'गतिशीलता और फीडबैक';

  @override
  String get quickMode => 'त्वरित मोड';

  @override
  String get quickModeDescription =>
      'सिर्फ़ चेक, स्विच और छोटे फ़ीडबैक की गति रखें।';

  @override
  String get haptics => 'हैप्टिक्स';

  @override
  String get hapticsDescription =>
      'समर्थित डिवाइस पर काम पूरा करते समय हल्का कंपन दें।';

  @override
  String get quickMotionStatus =>
      'MD3E त्वरित आंदोलन चालू है: फीडबैक स्पष्ट रहता है जबकि पूर्णताएँ संतोषजनक रहती हैं।';

  @override
  String get fullMotionStatus =>
      'पूर्ण MD3E मोशन चालू है: स्प्रिंग्स, कंफ़ेट्टी, और उत्सव प्रतिक्रिया एक बार में दिखाई देती है।';

  @override
  String get platforms => 'क्रॉस-प्लेटफ़ॉर्म';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'एक फ्लटर बिज़नेस कोर और एक प्रतिक्रियाशील इंटरफ़ेस।';

  @override
  String get webPlatformDescription =>
      'कार्य ब्राउज़र के localStorage में संग्रहीत होते हैं और कोई बैकएंड सर्वर नहीं है।';

  @override
  String get harmonyPlatformDescription =>
      'कोर को बदले बिना Flutter OHOS टूलचेन के माध्यम से कनेक्ट किया गया।';

  @override
  String get adapterBadge => 'एडाप्टर';

  @override
  String get navigation => 'दृश्य';

  @override
  String get watchTitle => 'वेयरेबल्स';

  @override
  String get watchDescription =>
      'बड़े नियंत्रणों और त्वरित कार्य क्रियाओं के साथ घड़ी-अनुकूल अनुकूली लेआउट।';

  @override
  String get yesterday => 'कल';

  @override
  String daysFromNow(int count) {
    return '$count दिनों में';
  }

  @override
  String daysAgo(int count) {
    return '$count दिन पहले';
  }

  @override
  String get storageSaveFailed =>
      'बदलाव सहेजे नहीं जा सके। काम अभी इस सत्र में सुरक्षित हैं; संग्रहण जाँचें और फिर कोशिश करें।';

  @override
  String get actionRetry => 'पुन: प्रयास करें';

  @override
  String get storageLoadFailed =>
      'सहेजे गए कार्य पढ़े नहीं जा सके। पुनर्प्राप्ति के लिए मूल डेटा सुरक्षित रखा गया।';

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
  String get reminders => 'रिमाइंडर';

  @override
  String get notificationsEnabled => 'रिमाइंडर चालू करें';

  @override
  String get notificationsDescription =>
      'मोबाइल पर सिस्टम सूचनाएँ और डेस्कटॉप पर ऐप के अंदर अलर्ट।';

  @override
  String get notificationLeadTime => 'पहले याद दिलाएँ';

  @override
  String get notificationLeadDescription =>
      'तय समय से कितना पहले रिमाइंडर दिखे, यह नियंत्रित करता है।';

  @override
  String get notificationPermissionFailed =>
      'सूचना की अनुमति नहीं मिली। रिमाइंडर न पहुँचें.';

  @override
  String get dueTime => 'समय';

  @override
  String get clearDueTime => 'समय हटाएँ';

  @override
  String get estimatedDuration => 'अनुमानित समय';

  @override
  String get minutesUnit => 'मिनट';

  @override
  String reminderMinutes(int minutes) {
    return 'अनुमानित $minutes मिनट';
  }

  @override
  String get urgentTask => 'ज़रूरी काम';

  @override
  String get urgentTaskDescription =>
      'उच्च प्राथमिकता वाले कार्य तत्काल अनुस्मारक का उपयोग करते हैं, जिनमें Android सुलभता टेकओवर और डेस्कटॉप पर पूर्ण-स्क्रीन अलर्ट शामिल हैं।';

  @override
  String get enableAccessibility => 'एक्सेसिबिलिटी टेकओवर चालू करें';

  @override
  String get accessibilityEnabled => 'एक्सेसिबिलिटी टेकओवर चालू है';

  @override
  String get urgentAccessibilityDescription =>
      'Every ToDo को ज़रूरी रिमाइंडर अपने आप खोलने देता है। केवल ज़रूरी कामों के लिए।';

  @override
  String get urgentTakeoverTitle => 'ज़रूरी काम';

  @override
  String get reminderOpen => 'काम देखें';

  @override
  String get reminderLater => 'बाद में';

  @override
  String get startNow => 'अभी शुरू करें';

  @override
  String get deviceMismatchTitle => 'डिवाइस प्रकार मेल नहीं खाता';

  @override
  String get deviceMismatchPhoneBuild =>
      'यह बिल्ड फ़ोन और टैबलेट के लिए है और घड़ी पर नहीं चल सकता। Wear OS घड़ी वाला बिल्ड इंस्टॉल करें।';

  @override
  String get deviceMismatchWatchBuild =>
      'यह Wear OS घड़ी वाला बिल्ड है और इस डिवाइस पर नहीं चल सकता। अपने प्लेटफ़ॉर्म के लिए मानक बिल्ड इंस्टॉल करें।';
}
