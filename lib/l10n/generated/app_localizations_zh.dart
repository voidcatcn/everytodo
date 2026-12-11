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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个结果',
    );
    return '$_temp0';
  }

  @override
  String get noScheduleToday => '今天还没有排期';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total 已完成 · 连续 $streak 天';
  }

  @override
  String upcomingScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件已安排日期',
    );
    return '$_temp0';
  }

  @override
  String openTaskCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件未完成',
    );
    return '$_temp0';
  }

  @override
  String completedRecordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件完成记录',
    );
    return '$_temp0';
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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选择 $count 项',
    );
    return '$_temp0';
  }

  @override
  String get selectAll => '全选';

  @override
  String get deleteSelectedTasks => '删除所选任务';

  @override
  String deleteSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '删除 $count 项',
    );
    return '$_temp0';
  }

  @override
  String deleteTasksTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '删除 $count 条任务？',
    );
    return '$_temp0';
  }

  @override
  String get deleteIrreversible => '删除后无法恢复。';

  @override
  String deletedTasksMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已删除 $count 条任务。',
    );
    return '$_temp0';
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
  String get watchTitle => '手表端';

  @override
  String get watchDescription => '路线图中：将复用领域模型与仓储接口，单独设计小屏交互。';

  @override
  String get yesterday => '昨天';

  @override
  String daysFromNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天后',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天前',
    );
    return '$_temp0';
  }

  @override
  String get storageSaveFailed => '保存失败。任务仍保留在当前会话中，请检查存储空间后重试。';

  @override
  String get actionRetry => '重试';

  @override
  String get storageLoadFailed => '无法读取已保存的任务。原始数据已保留，可用于恢复。';
}
