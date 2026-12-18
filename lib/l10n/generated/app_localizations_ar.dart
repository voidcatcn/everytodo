// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'كل شيء صغير مهم.';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionDelete => 'حذف';

  @override
  String get actionClose => 'إغلاق';

  @override
  String get actionUndo => 'تراجع';

  @override
  String get actionConfirm => 'تأكيد';

  @override
  String get navToday => 'اليوم';

  @override
  String get navUpcoming => 'القادم';

  @override
  String get navAll => 'الكل';

  @override
  String get navCompleted => 'المكتملة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get tasksTodayTitle => 'مهام اليوم';

  @override
  String get tasksUpcomingTitle => 'المهام القادمة';

  @override
  String get tasksAllTitle => 'جميع المهام';

  @override
  String get tasksCompletedTitle => 'المهام المكتملة';

  @override
  String get filteredResults => 'النتائج المفلترة';

  @override
  String resultCount(int count) {
    return 'النتائج: $count';
  }

  @override
  String get noScheduleToday => 'لا توجد أشياء مجدولة لليوم';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total مكتملة · سلسلة من $streak أيام';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'المجدولة: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'المفتوحة: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'المكتملة: $count';
  }

  @override
  String get searchTasks => 'ابحث عن مهام';

  @override
  String get collapseSearch => 'إغلاق البحث';

  @override
  String get newTask => 'مهمة جديدة';

  @override
  String get filterTasks => 'تصفية المهام';

  @override
  String get collapseFilters => 'إغلاق الفلاتر';

  @override
  String get moreActions => 'المزيد من الإجراءات';

  @override
  String get batchSelect => 'تحديد متعدد';

  @override
  String get searchTasksOrNotes => 'بحث عن المهام أو الملاحظات';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get filterAll => 'الكل';

  @override
  String get clearCategoryFilter => 'مسح تصفية الفئة';

  @override
  String get taskAdded => 'تمت الإضافة إلى قائمتك.';

  @override
  String get taskUpdated => 'تم تحديث المهمة.';

  @override
  String get taskDeleted => 'تم حذف المهمة.';

  @override
  String get exitSelection => 'خروج من الاختيار';

  @override
  String selectedCount(int count) {
    return 'تم الاختيار: $count';
  }

  @override
  String get selectAll => 'اختر الكل';

  @override
  String get deleteSelectedTasks => 'حذف المهام المحددة';

  @override
  String deleteSelectedCount(int count) {
    return 'حذف ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'حذف المهام؟ ($count)';
  }

  @override
  String get deleteIrreversible => 'لا يمكن التراجع عن هذا.';

  @override
  String deletedTasksMessage(int count) {
    return 'المهام المحذوفة: $count.';
  }

  @override
  String get allDoneToday => 'اكتملت كل مهام اليوم.';

  @override
  String get praiseCompleted => 'تم. استمر على وتيرتك الخاصة.';

  @override
  String get praiseSmallStep => 'هذه الخطوة الصغيرة لها قيمتها.';

  @override
  String get praiseNiceWork => 'عمل رائع. حافظ على إيقاعك.';

  @override
  String get praiseCrisp => 'تم بشكل نظيف.';

  @override
  String get praiseProgress => 'اليوم تحرك خطوةً إلى الأمام أكثر قليلاً.';

  @override
  String get emptyFilteredTitle => 'لا توجد مهام مطابقة';

  @override
  String get emptyTodayTitle => 'اليوم يبدو خفيفًا';

  @override
  String get emptyUpcomingTitle => 'لا شيء قادم بعد';

  @override
  String get emptyAllTitle => 'لا توجد مهام مفتوحة';

  @override
  String get emptyCompletedTitle => 'لا توجد مهام مكتملة بعد';

  @override
  String get emptyFilteredDescription =>
      'حاول استخدام مصطلح بحث أو فئة مختلفة.';

  @override
  String get emptyTodayDescription =>
      'أضف شيئًا صغيرًا واحدًا تريد إنجازه اليوم.';

  @override
  String get emptyUpcomingDescription => 'اكتب ما تريد فعله لاحقًا.';

  @override
  String get emptyAllDescription => 'أضف مهمة جديدة.';

  @override
  String get emptyCompletedDescription => 'ستظهر مهامك المكتملة هنا.';

  @override
  String get clearFilters => 'مسح الفلاتر';

  @override
  String get addTask => 'أضف مهمة';

  @override
  String get categoryInbox => 'صندوق الوارد';

  @override
  String get categoryPersonal => 'شخصي';

  @override
  String get categoryWork => 'عمل';

  @override
  String get categoryHealth => 'صحة';

  @override
  String get categoryStudy => 'دراسة';

  @override
  String get priorityLow => 'أولوية منخفضة';

  @override
  String get priorityNormal => 'عادي';

  @override
  String get priorityHigh => 'أولوية عالية';

  @override
  String get priorityBadge => 'أولوية';

  @override
  String overdueDate(String date) {
    return 'متأخر · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'كل $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'شهريًا في اليوم $day';
  }

  @override
  String get editTask => 'تعديل المهمة';

  @override
  String get selectTask => 'اختر المهمة';

  @override
  String get deselectTask => 'إلغاء تحديد المهمة';

  @override
  String get markIncomplete => 'وضع علامة غير مكتمل';

  @override
  String get completeTask => 'أكمل المهمة';

  @override
  String get addTaskHeading => 'سجّل شيئًا صغيرًا';

  @override
  String get editTaskHeading => 'عدل المهمة';

  @override
  String get addTaskSubtitle =>
      'لا تحتاج إلى رؤية الطريق كله، فقط الخطوة التالية.';

  @override
  String get editTaskSubtitle => 'اضبط التفاصيل لتناسب ما تحتاجه الآن.';

  @override
  String get taskTitleLabel => 'ما الذي يحتاج إلى القيام به؟';

  @override
  String get taskTitleHint =>
      'على سبيل المثال: نظم ملاحظات القراءة لهذا الأسبوع';

  @override
  String get taskTitleValidation => 'اكتب مهمة أولاً.';

  @override
  String get taskNoteLabel => 'ملاحظات (اختياري)';

  @override
  String get taskNoteHint => 'اترك بعض السياق لنفسك في المستقبل';

  @override
  String get taskCategoryField => 'الفئة';

  @override
  String get taskPriorityField => 'الأولوية';

  @override
  String get deleteTaskTooltip => 'حذف المهمة';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get addToTodo => 'أضف إلى القائمة';

  @override
  String get scheduleAndRepeat => 'جدولة وتكرار';

  @override
  String get repeatNone => 'لا يتكرر';

  @override
  String get repeatWeekly => 'أسبوعي';

  @override
  String get repeatMonthly => 'شهري';

  @override
  String get noDueDate => 'لا يوجد تاريخ';

  @override
  String get dueToday => 'اليوم';

  @override
  String get dueTomorrow => 'غدًا';

  @override
  String get selectDate => 'اختيار التاريخ';

  @override
  String nextOccurrence(String date) {
    return 'التالي: $date';
  }

  @override
  String get weekdayField => 'يوم الأسبوع';

  @override
  String get dayOfMonthField => 'يوم الشهر';

  @override
  String dayOfMonthOption(int day) {
    return 'اليوم $day';
  }

  @override
  String get monthlyFallback =>
      'إذا لم يكن هذا اليوم موجودًا، تنتقل المهمة إلى آخر يوم في الشهر.';

  @override
  String get chooseTaskDate => 'اختر تاريخ المهمة';

  @override
  String get deleteTaskTitle => 'حذف هذه المهمة؟';

  @override
  String get deleteTaskContent =>
      'لا يمكن التراجع عن هذا. تقدمك الآخر لن يتأثر.';

  @override
  String get keepTask => 'إبقاء';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsIntro => 'اضبط Every ToDo على إيقاعك.';

  @override
  String get appearance => 'المظهر';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystem => 'النظام';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'الحركة والتغذية الراجعة';

  @override
  String get quickMode => 'الوضع السريع';

  @override
  String get quickModeDescription =>
      'احتفظ فقط بحركة التحديد والتبديل والملاحظات القصيرة.';

  @override
  String get haptics => 'اللمس الحسي';

  @override
  String get hapticsDescription =>
      'اهتزاز خفيف عند إكمال مهمة على الأجهزة المدعومة.';

  @override
  String get quickMotionStatus =>
      'ميزة الحركة السريعة MD3E مفعّلة: يبقى التعليق حادًا بينما تظل الإكمالات مرضية.';

  @override
  String get fullMotionStatus =>
      'حركة MD3E الكاملة مفعلة: الينابيع والكونفيتي وتعليقات الاحتفال تظهر معًا.';

  @override
  String get platforms => 'عبر المنصات';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'نواة Flutter واحدة وواجهة متجاوبة واحدة.';

  @override
  String get webPlatformDescription =>
      'يتم تخزين المهام في التخزين المحلي للمتصفح بدون خادم خلفي.';

  @override
  String get harmonyPlatformDescription =>
      'متصل من خلال سلسلة أدوات Flutter OHOS دون تغيير الجوهر.';

  @override
  String get adapterBadge => 'المحول';

  @override
  String get navigation => 'العروض';

  @override
  String get watchTitle => 'الأجهزة القابلة للارتداء';

  @override
  String get watchDescription =>
      'تصميم متكيف للساعات مع أزرار أكبر وإجراءات مهام سريعة.';

  @override
  String get yesterday => 'أمس';

  @override
  String daysFromNow(int count) {
    return 'بعد $count أيام';
  }

  @override
  String daysAgo(int count) {
    return 'منذ $count أيام';
  }

  @override
  String get storageSaveFailed =>
      'تعذّر حفظ التغييرات. مهامك ما زالت في هذه الجلسة؛ تحقّق من مساحة التخزين ثم أعد المحاولة.';

  @override
  String get actionRetry => 'إعادة المحاولة';

  @override
  String get storageLoadFailed =>
      'تعذّرت قراءة المهام المحفوظة. تم الاحتفاظ بالبيانات الأصلية لإمكانية الاسترداد.';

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
  String get reminders => 'التذكيرات';

  @override
  String get notificationsEnabled => 'تفعيل التذكيرات';

  @override
  String get notificationsDescription =>
      'إشعارات النظام على الهاتف، وتنبيهات داخل التطبيق على سطح المكتب.';

  @override
  String get notificationLeadTime => 'التنبيه مسبقًا';

  @override
  String get notificationLeadDescription =>
      'يحدد كم من الوقت قبل الموعد المخطط يظهر التذكير.';

  @override
  String get notificationPermissionFailed =>
      'لم يتم منح إذن الإشعارات. قد لا تصل التذكيرات.';

  @override
  String get dueTime => 'الوقت';

  @override
  String get clearDueTime => 'مسح الوقت';

  @override
  String get estimatedDuration => 'الوقت المتوقع';

  @override
  String get minutesUnit => 'دقيقة';

  @override
  String reminderMinutes(int minutes) {
    return 'الوقت المتوقع: $minutes دقيقة';
  }

  @override
  String get urgentTask => 'مهمة عاجلة';

  @override
  String get urgentTaskDescription =>
      'تستخدم المهام ذات الأولوية العالية تذكيرات عاجلة، بما في ذلك التحكم عبر إمكانية الوصول في Android والتنبيه بملء الشاشة على سطح المكتب.';

  @override
  String get enableAccessibility => 'تفعيل التحكم عبر إمكانية الوصول';

  @override
  String get accessibilityEnabled => 'التحكم عبر إمكانية الوصول مفعّل';

  @override
  String get urgentAccessibilityDescription =>
      'يسمح لـ Every ToDo بفتح التذكيرات العاجلة تلقائيًا. يُستخدم للمهام العاجلة فقط.';

  @override
  String get urgentTakeoverTitle => 'مهمة عاجلة';

  @override
  String get reminderOpen => 'عرض المهمة';

  @override
  String get reminderLater => 'لاحقًا';

  @override
  String get startNow => 'ابدأ الآن';

  @override
  String get deviceMismatchTitle => 'عدم تطابق نوع الجهاز';

  @override
  String get deviceMismatchPhoneBuild =>
      'هذا الإصدار مخصص للهواتف والأجهزة اللوحية ولا يمكن تشغيله على الساعة. ثبّت إصدار ساعة Wear OS.';

  @override
  String get deviceMismatchWatchBuild =>
      'هذا إصدار ساعة Wear OS ولا يمكن تشغيله على هذا الجهاز. ثبّت الإصدار القياسي الخاص بمنصتك.';
}
