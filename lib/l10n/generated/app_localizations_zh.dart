// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => '每一件小事，都算数。';

  @override
  String get actionCancel => '取消';

  @override
  String get actionDelete => '删除';

  @override
  String get actionClose => '关闭';

  @override
  String get actionUndo => '撤销';

  @override
  String get actionConfirm => '确定';

  @override
  String get navToday => '今日';

  @override
  String get navUpcoming => '即将到来';

  @override
  String get navAll => '全部';

  @override
  String get navCompleted => '已完成';

  @override
  String get navSettings => '设置';

  @override
  String get tasksTodayTitle => '今日任务';

  @override
  String get tasksUpcomingTitle => '即将到来的任务';

  @override
  String get tasksAllTitle => '全部任务';

  @override
  String get tasksCompletedTitle => '已完成任务';

  @override
  String get filteredResults => '筛选结果';

  @override
  String resultCount(int count) {
    return '$count 个结果';
  }

  @override
  String get noScheduleToday => '今天还没有排期';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total 已完成 · 连续 $streak 天';
  }

  @override
  String upcomingScheduledCount(int count) {
    return '$count 件已安排日期';
  }

  @override
  String openTaskCount(int count) {
    return '$count 件未完成';
  }

  @override
  String completedRecordCount(int count) {
    return '$count 件完成记录';
  }

  @override
  String get searchTasks => '搜索任务';

  @override
  String get collapseSearch => '收起搜索';

  @override
  String get newTask => '新建任务';

  @override
  String get filterTasks => '筛选任务';

  @override
  String get collapseFilters => '收起筛选';

  @override
  String get moreActions => '更多操作';

  @override
  String get batchSelect => '批量选择';

  @override
  String get searchTasksOrNotes => '搜索任务或备注';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get filterAll => '全部';

  @override
  String get clearCategoryFilter => '清除分类筛选';

  @override
  String get taskAdded => '已加入清单。';

  @override
  String get taskUpdated => '任务已更新。';

  @override
  String get taskDeleted => '任务已删除。';

  @override
  String get exitSelection => '退出选择';

  @override
  String selectedCount(int count) {
    return '已选择 $count 项';
  }

  @override
  String get selectAll => '全选';

  @override
  String get deleteSelectedTasks => '删除所选任务';

  @override
  String deleteSelectedCount(int count) {
    return '删除 $count 项';
  }

  @override
  String deleteTasksTitle(int count) {
    return '删除 $count 条任务？';
  }

  @override
  String get deleteIrreversible => '删除后无法恢复。';

  @override
  String deletedTasksMessage(int count) {
    return '已删除 $count 条任务。';
  }

  @override
  String get allDoneToday => '今天的任务，全部完成了。';

  @override
  String get praiseCompleted => '完成了，继续按自己的节奏来。';

  @override
  String get praiseSmallStep => '这一小步已经算数。';

  @override
  String get praiseNiceWork => '做得很好，保持节奏。';

  @override
  String get praiseCrisp => '完成得很利落。';

  @override
  String get praiseProgress => '今天的进度又向前了一点。';

  @override
  String get emptyFilteredTitle => '没有找到匹配的任务';

  @override
  String get emptyTodayTitle => '今天很轻盈';

  @override
  String get emptyUpcomingTitle => '接下来还没有安排';

  @override
  String get emptyAllTitle => '没有未完成任务';

  @override
  String get emptyCompletedTitle => '还没有完成记录';

  @override
  String get emptyFilteredDescription => '调整搜索词或分类后再试。';

  @override
  String get emptyTodayDescription => '添加一件今天想完成的小事。';

  @override
  String get emptyUpcomingDescription => '把未来要做的事记下来。';

  @override
  String get emptyAllDescription => '添加一件新的任务。';

  @override
  String get emptyCompletedDescription => '完成第一件任务后，这里会留下记录。';

  @override
  String get clearFilters => '清除筛选';

  @override
  String get addTask => '添加任务';

  @override
  String get categoryInbox => '收件箱';

  @override
  String get categoryPersonal => '生活';

  @override
  String get categoryWork => '工作';

  @override
  String get categoryHealth => '健康';

  @override
  String get categoryStudy => '学习';

  @override
  String get priorityLow => '低优先级';

  @override
  String get priorityNormal => '普通';

  @override
  String get priorityHigh => '高优先级';

  @override
  String get priorityBadge => '优先';

  @override
  String overdueDate(String date) {
    return '逾期 · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return '每$weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return '每月$day日';
  }

  @override
  String get editTask => '编辑任务';

  @override
  String get selectTask => '选择任务';

  @override
  String get deselectTask => '取消选择任务';

  @override
  String get markIncomplete => '标记为未完成';

  @override
  String get completeTask => '完成任务';

  @override
  String get addTaskHeading => '记下一件小事';

  @override
  String get editTaskHeading => '编辑任务';

  @override
  String get addTaskSubtitle => '不用想得太远，此刻的一步就很好';

  @override
  String get editTaskSubtitle => '调整细节，让它更适合现在的你';

  @override
  String get taskTitleLabel => '要做什么？';

  @override
  String get taskTitleHint => '例如：整理本周的阅读笔记';

  @override
  String get taskTitleValidation => '先写下一个任务吧';

  @override
  String get taskNoteLabel => '补充说明（可选）';

  @override
  String get taskNoteHint => '给未来的自己留一点上下文';

  @override
  String get taskCategoryField => '放进哪个分类';

  @override
  String get taskPriorityField => '优先级';

  @override
  String get deleteTaskTooltip => '删除任务';

  @override
  String get saveChanges => '保存修改';

  @override
  String get addToTodo => '加入清单';

  @override
  String get scheduleAndRepeat => '计划与重复';

  @override
  String get repeatNone => '不重复';

  @override
  String get repeatWeekly => '每周';

  @override
  String get repeatMonthly => '每月';

  @override
  String get noDueDate => '不设日期';

  @override
  String get dueToday => '今天';

  @override
  String get dueTomorrow => '明天';

  @override
  String get selectDate => '选择日期';

  @override
  String nextOccurrence(String date) {
    return '下次：$date';
  }

  @override
  String get weekdayField => '每周几';

  @override
  String get dayOfMonthField => '每月几日';

  @override
  String dayOfMonthOption(int day) {
    return '$day 日';
  }

  @override
  String get monthlyFallback => '若当月没有该日期，将安排在当月最后一天。';

  @override
  String get chooseTaskDate => '选择任务日期';

  @override
  String get deleteTaskTitle => '删除这条任务？';

  @override
  String get deleteTaskContent => '删除后无法恢复，但你的其他进度不会受到影响。';

  @override
  String get keepTask => '保留';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsIntro => '把 Every ToDo 调成适合你的节奏。';

  @override
  String get appearance => '外观';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get language => '语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => '动效与反馈';

  @override
  String get quickMode => '快速模式';

  @override
  String get quickModeDescription => '只保留勾选、切换和短促反馈，跳过长时庆祝动效。';

  @override
  String get haptics => '触感反馈';

  @override
  String get hapticsDescription => '在支持的设备上，完成任务时给出轻柔触感。';

  @override
  String get quickMotionStatus => '当前使用 MD3E 快速动效：反馈更利落，仍保留完成任务时的即时满足感。';

  @override
  String get fullMotionStatus => '当前使用完整 MD3E 动效：弹簧、彩纸与庆祝提示会一起出现。';

  @override
  String get platforms => '跨平台';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription => '共享同一套 Flutter 业务核心与响应式界面。';

  @override
  String get webPlatformDescription => '任务保存在浏览器 localStorage，不依赖后端服务器。';

  @override
  String get harmonyPlatformDescription => '通过 Flutter OHOS 工具链接入，核心层无需改动。';

  @override
  String get adapterBadge => '适配层';

  @override
  String get navigation => '视图';

  @override
  String get watchTitle => '手表端';

  @override
  String get watchDescription => '适配手表小屏与圆屏，提供更大的按钮、快捷视图切换和专注任务操作。';

  @override
  String get yesterday => '昨天';

  @override
  String daysFromNow(int count) {
    return '$count 天后';
  }

  @override
  String daysAgo(int count) {
    return '$count 天前';
  }

  @override
  String get storageSaveFailed => '保存失败。任务仍保留在当前会话中，请检查存储空间后重试。';

  @override
  String get actionRetry => '重试';

  @override
  String get storageLoadFailed => '无法读取已保存的任务。原始数据已保留，可用于恢复。';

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
  String get reminders => '提醒';

  @override
  String get notificationsEnabled => '启用提醒';

  @override
  String get notificationsDescription => '移动端使用系统通知，桌面端使用应用内提醒。';

  @override
  String get notificationLeadTime => '提前通知';

  @override
  String get notificationLeadDescription => '控制提醒比计划任务时间提前多久出现。';

  @override
  String get notificationPermissionFailed => '通知权限未开启，任务提醒可能无法送达。';

  @override
  String get dueTime => '具体时间';

  @override
  String get clearDueTime => '清除时间';

  @override
  String get estimatedDuration => '预计耗时';

  @override
  String get minutesUnit => '分钟';

  @override
  String reminderMinutes(int minutes) {
    return '预计 $minutes 分钟';
  }

  @override
  String get urgentTask => '紧急任务';

  @override
  String get urgentTaskDescription =>
      '高优先级任务会使用紧急提醒，并可使用 Android 无障碍霸屏和桌面全屏提醒。';

  @override
  String get enableAccessibility => '开启无障碍霸屏';

  @override
  String get accessibilityEnabled => '无障碍霸屏已开启';

  @override
  String get urgentAccessibilityDescription =>
      '允许 Every ToDo 自动打开紧急提醒，仅用于紧急任务。';

  @override
  String get urgentTakeoverTitle => '紧急任务';

  @override
  String get reminderOpen => '查看任务';

  @override
  String get reminderLater => '稍后';

  @override
  String get startNow => '现在开始';

  @override
  String get deviceMismatchTitle => '设备类型不匹配';

  @override
  String get deviceMismatchPhoneBuild =>
      '当前是手机和平板版本，无法在手表上运行。请安装 Wear OS 手表版本。';

  @override
  String get deviceMismatchWatchBuild =>
      '当前是 Wear OS 手表版本，无法在这台设备上运行。请安装适合当前平台的标准版本。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => '每一件小事，都算數。';

  @override
  String get actionCancel => '取消';

  @override
  String get actionDelete => '刪除';

  @override
  String get actionClose => '關閉';

  @override
  String get actionUndo => '復原';

  @override
  String get actionConfirm => '確認';

  @override
  String get navToday => '今日';

  @override
  String get navUpcoming => '即將到來';

  @override
  String get navAll => '全部';

  @override
  String get navCompleted => '已完成';

  @override
  String get navSettings => '設定';

  @override
  String get tasksTodayTitle => '今天的任務';

  @override
  String get tasksUpcomingTitle => '即將到來的任務';

  @override
  String get tasksAllTitle => '所有任務';

  @override
  String get tasksCompletedTitle => '已完成的任務';

  @override
  String get filteredResults => '篩選結果';

  @override
  String resultCount(int count) {
    return '結果：$count';
  }

  @override
  String get noScheduleToday => '今天沒有安排';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total 已完成 · 連續 $streak 天';
  }

  @override
  String upcomingScheduledCount(int count) {
    return '已安排：$count';
  }

  @override
  String openTaskCount(int count) {
    return '未完成：$count';
  }

  @override
  String completedRecordCount(int count) {
    return '完成紀錄：$count';
  }

  @override
  String get searchTasks => '搜尋任務';

  @override
  String get collapseSearch => '關閉搜尋';

  @override
  String get newTask => '新增任務';

  @override
  String get filterTasks => '篩選任務';

  @override
  String get collapseFilters => '關閉篩選';

  @override
  String get moreActions => '更多操作';

  @override
  String get batchSelect => '選擇多個';

  @override
  String get searchTasksOrNotes => '搜尋任務或筆記';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get filterAll => '全部';

  @override
  String get clearCategoryFilter => '清除類別篩選';

  @override
  String get taskAdded => '已加入清單。';

  @override
  String get taskUpdated => '任務已更新。';

  @override
  String get taskDeleted => '任務已刪除。';

  @override
  String get exitSelection => '退出選取';

  @override
  String selectedCount(int count) {
    return '已選取 $count 項';
  }

  @override
  String get selectAll => '全選';

  @override
  String get deleteSelectedTasks => '刪除所選任務';

  @override
  String deleteSelectedCount(int count) {
    return '刪除 ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return '刪除 $count 條任務？';
  }

  @override
  String get deleteIrreversible => '此操作無法復原。';

  @override
  String deletedTasksMessage(int count) {
    return '已刪除 $count 條任務。';
  }

  @override
  String get allDoneToday => '今天的任務，全部完成了。';

  @override
  String get praiseCompleted => '完成了。按照你自己的步調繼續。';

  @override
  String get praiseSmallStep => '那一小步也算數。';

  @override
  String get praiseNiceWork => '做得很好。保持你的節奏。';

  @override
  String get praiseCrisp => '處理得很乾淨。';

  @override
  String get praiseProgress => '今天又前進了一點。';

  @override
  String get emptyFilteredTitle => '沒有匹配的任務';

  @override
  String get emptyTodayTitle => '今天很輕盈';

  @override
  String get emptyUpcomingTitle => '接下來還沒有安排';

  @override
  String get emptyAllTitle => '沒有未完成的任務';

  @override
  String get emptyCompletedTitle => '還沒有完成紀錄';

  @override
  String get emptyFilteredDescription => '試試不同的搜尋詞或類別。';

  @override
  String get emptyTodayDescription => '新增一件你今天想完成的小事。';

  @override
  String get emptyUpcomingDescription => '寫下你稍後想做的事情。';

  @override
  String get emptyAllDescription => '新增任務。';

  @override
  String get emptyCompletedDescription => '您完成的任務將顯示在這裡。';

  @override
  String get clearFilters => '清除篩選';

  @override
  String get addTask => '新增任務';

  @override
  String get categoryInbox => '收件匣';

  @override
  String get categoryPersonal => '個人';

  @override
  String get categoryWork => '工作';

  @override
  String get categoryHealth => '健康';

  @override
  String get categoryStudy => '學習';

  @override
  String get priorityLow => '低優先級';

  @override
  String get priorityNormal => '普通';

  @override
  String get priorityHigh => '高優先級';

  @override
  String get priorityBadge => '優先';

  @override
  String overdueDate(String date) {
    return '逾期 · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return '每$weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return '每月的 $day 日';
  }

  @override
  String get editTask => '編輯任務';

  @override
  String get selectTask => '選擇任務';

  @override
  String get deselectTask => '取消選擇任務';

  @override
  String get markIncomplete => '標記為未完成';

  @override
  String get completeTask => '完成任務';

  @override
  String get addTaskHeading => '記下一件小事';

  @override
  String get editTaskHeading => '編輯任務';

  @override
  String get addTaskSubtitle => '不用想得太遠，此刻的一步就很好';

  @override
  String get editTaskSubtitle => '調整細節，讓它更適合現在的你';

  @override
  String get taskTitleLabel => '要做什麼？';

  @override
  String get taskTitleHint => '例如：整理本週的閱讀筆記';

  @override
  String get taskTitleValidation => '先寫下一個任務吧';

  @override
  String get taskNoteLabel => '備註（可選）';

  @override
  String get taskNoteHint => '給未來的自己留一點上下文';

  @override
  String get taskCategoryField => '類別';

  @override
  String get taskPriorityField => '優先順序';

  @override
  String get deleteTaskTooltip => '刪除任務';

  @override
  String get saveChanges => '儲存變更';

  @override
  String get addToTodo => '加入清單';

  @override
  String get scheduleAndRepeat => '排程與重複';

  @override
  String get repeatNone => '不重複';

  @override
  String get repeatWeekly => '每週';

  @override
  String get repeatMonthly => '每月';

  @override
  String get noDueDate => '無日期';

  @override
  String get dueToday => '今天';

  @override
  String get dueTomorrow => '明天';

  @override
  String get selectDate => '選擇日期';

  @override
  String nextOccurrence(String date) {
    return '下次：$date';
  }

  @override
  String get weekdayField => '星期幾';

  @override
  String get dayOfMonthField => '每月日期';

  @override
  String dayOfMonthOption(int day) {
    return '日 $day';
  }

  @override
  String get monthlyFallback => '如果該日不存在，任務將移至本月的最後一天。';

  @override
  String get chooseTaskDate => '選擇任務日期';

  @override
  String get deleteTaskTitle => '刪除此任務？';

  @override
  String get deleteTaskContent => '此操作無法復原。您的其他進度不受影響。';

  @override
  String get keepTask => '保留';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsIntro => '把 Every ToDo 調成適合你的節奏。';

  @override
  String get appearance => '外觀';

  @override
  String get themeSystem => '系統';

  @override
  String get themeLight => '亮色';

  @override
  String get themeDark => '暗色';

  @override
  String get language => '語言';

  @override
  String get languageSystem => '系統';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => '動態與回饋';

  @override
  String get quickMode => '快速模式';

  @override
  String get quickModeDescription => '只保留勾選、切換和短暫回饋，跳過長時間慶祝動效。';

  @override
  String get haptics => '觸覺';

  @override
  String get hapticsDescription => '在支援的裝置上，完成任務時給出輕柔觸感。';

  @override
  String get quickMotionStatus => '目前使用 MD3E 快速動效：回饋更俐落，仍保留完成任務時的即時滿足感。';

  @override
  String get fullMotionStatus => '目前使用完整 MD3E 動效：彈簧、彩紙與慶祝提示會一起出現。';

  @override
  String get platforms => '跨平台';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription => '共享同一套 Flutter 業務核心與響應式介面。';

  @override
  String get webPlatformDescription => '任務儲存在瀏覽器 localStorage，無需後端伺服器。';

  @override
  String get harmonyPlatformDescription => '通過 Flutter OHOS 工具鏈連接，核心未改變。';

  @override
  String get adapterBadge => '適配器';

  @override
  String get navigation => '檢視';

  @override
  String get watchTitle => '可穿戴設備';

  @override
  String get watchDescription => '適配手錶小螢幕與圓形螢幕，提供更大的按鈕、快捷檢視切換和專注任務操作。';

  @override
  String get yesterday => '昨天';

  @override
  String daysFromNow(int count) {
    return '$count 天後';
  }

  @override
  String daysAgo(int count) {
    return '$count 天前';
  }

  @override
  String get storageSaveFailed => '儲存失敗。任務仍保留在目前工作階段中，請檢查儲存空間後重試。';

  @override
  String get actionRetry => '重試';

  @override
  String get storageLoadFailed => '無法讀取已儲存的任務。原始資料已保留，可用於還原。';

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
  String get reminders => '提醒';

  @override
  String get notificationsEnabled => '啟用提醒';

  @override
  String get notificationsDescription => '行動裝置使用系統通知，桌面端使用應用程式內提醒。';

  @override
  String get notificationLeadTime => '提前通知';

  @override
  String get notificationLeadDescription => '控制提醒比預定任務時間提前多久出現。';

  @override
  String get notificationPermissionFailed => '通知權限未開啟，任務提醒可能無法送達。';

  @override
  String get dueTime => '具體時間';

  @override
  String get clearDueTime => '清除時間';

  @override
  String get estimatedDuration => '預計耗時';

  @override
  String get minutesUnit => '分鐘';

  @override
  String reminderMinutes(int minutes) {
    return '預計 $minutes 分鐘';
  }

  @override
  String get urgentTask => '緊急任務';

  @override
  String get urgentTaskDescription =>
      '高優先順序任務會使用緊急提醒，並可使用 Android 無障礙接管與桌面全螢幕提醒。';

  @override
  String get enableAccessibility => '開啟無障礙接管';

  @override
  String get accessibilityEnabled => '無障礙接管已開啟';

  @override
  String get urgentAccessibilityDescription =>
      '允許 Every ToDo 自動開啟緊急提醒，僅用於緊急任務。';

  @override
  String get urgentTakeoverTitle => '緊急任務';

  @override
  String get reminderOpen => '查看任務';

  @override
  String get reminderLater => '稍後';

  @override
  String get startNow => '現在開始';

  @override
  String get deviceMismatchTitle => '裝置類型不相符';

  @override
  String get deviceMismatchPhoneBuild =>
      '目前是手機與平板版本，無法在手錶上執行。請安裝 Wear OS 手錶版本。';

  @override
  String get deviceMismatchWatchBuild =>
      '目前是 Wear OS 手錶版本，無法在這部裝置上執行。請安裝適合目前平台的標準版本。';
}
