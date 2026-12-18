// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => '작은 일도 중요해요.';

  @override
  String get actionCancel => '취소';

  @override
  String get actionDelete => '삭제';

  @override
  String get actionClose => '닫기';

  @override
  String get actionUndo => '실행 취소';

  @override
  String get actionConfirm => '확인';

  @override
  String get navToday => '오늘';

  @override
  String get navUpcoming => '예정';

  @override
  String get navAll => '전체';

  @override
  String get navCompleted => '완료됨';

  @override
  String get navSettings => '설정';

  @override
  String get tasksTodayTitle => '오늘 할 일';

  @override
  String get tasksUpcomingTitle => '예정된 할 일';

  @override
  String get tasksAllTitle => '전체 할 일';

  @override
  String get tasksCompletedTitle => '완료한 할 일';

  @override
  String get filteredResults => '필터링된 결과';

  @override
  String resultCount(int count) {
    return '결과: $count';
  }

  @override
  String get noScheduleToday => '오늘 예정된 일정이 없습니다';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total 완료 · $streak일 연속';
  }

  @override
  String upcomingScheduledCount(int count) {
    return '예정: $count';
  }

  @override
  String openTaskCount(int count) {
    return '미완료: $count';
  }

  @override
  String completedRecordCount(int count) {
    return '완료: $count';
  }

  @override
  String get searchTasks => '할 일 검색';

  @override
  String get collapseSearch => '검색 닫기';

  @override
  String get newTask => '새 할 일';

  @override
  String get filterTasks => '할 일 필터';

  @override
  String get collapseFilters => '필터 닫기';

  @override
  String get moreActions => '더 보기';

  @override
  String get batchSelect => '여러 항목 선택';

  @override
  String get searchTasksOrNotes => '작업 또는 메모 검색';

  @override
  String get clearSearch => '검색 지우기';

  @override
  String get filterAll => '모두';

  @override
  String get clearCategoryFilter => '카테고리 필터 지우기';

  @override
  String get taskAdded => '목록에 추가했어요.';

  @override
  String get taskUpdated => '할 일을 수정했어요.';

  @override
  String get taskDeleted => '할 일을 삭제했어요.';

  @override
  String get exitSelection => '선택 종료';

  @override
  String selectedCount(int count) {
    return '선택: $count';
  }

  @override
  String get selectAll => '모두 선택';

  @override
  String get deleteSelectedTasks => '선택한 작업 삭제';

  @override
  String deleteSelectedCount(int count) {
    return '삭제 ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return '할 일을 삭제할까요? ($count)';
  }

  @override
  String get deleteIrreversible => '이 작업은 되돌릴 수 없습니다.';

  @override
  String deletedTasksMessage(int count) {
    return '할 일 $count개를 삭제했어요.';
  }

  @override
  String get allDoneToday => '오늘 할 일을 모두 마쳤어요.';

  @override
  String get praiseCompleted => '완료했어요. 자신의 속도로 계속해요.';

  @override
  String get praiseSmallStep => '그 작은 한 걸음도 의미가 있어요.';

  @override
  String get praiseNiceWork => '잘했어요. 리듬을 이어 가요.';

  @override
  String get praiseCrisp => '깔끔하게 끝냈어요.';

  @override
  String get praiseProgress => '오늘 조금 더 앞으로 나아갔어요.';

  @override
  String get emptyFilteredTitle => '조건에 맞는 할 일이 없어요';

  @override
  String get emptyTodayTitle => '오늘은 가벼워요';

  @override
  String get emptyUpcomingTitle => '아직 예정된 일이 없어요';

  @override
  String get emptyAllTitle => '남은 할 일이 없어요';

  @override
  String get emptyCompletedTitle => '아직 완료한 일이 없어요';

  @override
  String get emptyFilteredDescription => '다른 검색어 또는 카테고리를 시도해 보세요.';

  @override
  String get emptyTodayDescription => '오늘 끝내고 싶은 작은 것을 하나 추가해 보세요.';

  @override
  String get emptyUpcomingDescription => '나중에 하고 싶은 것을 적어보세요.';

  @override
  String get emptyAllDescription => '새 할 일을 추가해 보세요.';

  @override
  String get emptyCompletedDescription => '완료한 일이 여기에 쌓여요.';

  @override
  String get clearFilters => '필터 지우기';

  @override
  String get addTask => '할 일 추가';

  @override
  String get categoryInbox => '받은 편지함';

  @override
  String get categoryPersonal => '개인';

  @override
  String get categoryWork => '업무';

  @override
  String get categoryHealth => '건강';

  @override
  String get categoryStudy => '공부';

  @override
  String get priorityLow => '낮은 우선순위';

  @override
  String get priorityNormal => '보통';

  @override
  String get priorityHigh => '높은 우선순위';

  @override
  String get priorityBadge => '우선순위';

  @override
  String overdueDate(String date) {
    return '기한 초과 · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return '매 $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return '월별 $day일';
  }

  @override
  String get editTask => '작업 편집';

  @override
  String get selectTask => '작업 선택';

  @override
  String get deselectTask => '작업 선택 해제';

  @override
  String get markIncomplete => '미완료로 표시';

  @override
  String get completeTask => '할 일 완료';

  @override
  String get addTaskHeading => '작은 일 하나를 적어 보세요';

  @override
  String get editTaskHeading => '작업 편집';

  @override
  String get addTaskSubtitle => '전체 계획은 몰라도 괜찮아요. 다음 한 걸음이면 충분해요.';

  @override
  String get editTaskSubtitle => '지금 필요한 것에 맞게 내용을 다듬으세요.';

  @override
  String get taskTitleLabel => '무엇을 해야 하나요?';

  @override
  String get taskTitleHint => '예: 이번 주 독서 노트 정리하기';

  @override
  String get taskTitleValidation => '먼저 할 일을 적어 주세요.';

  @override
  String get taskNoteLabel => '노트 (선택 사항)';

  @override
  String get taskNoteHint => '미래의 나에게 힌트를 남겨 두세요.';

  @override
  String get taskCategoryField => '카테고리';

  @override
  String get taskPriorityField => '우선순위';

  @override
  String get deleteTaskTooltip => '작업 삭제';

  @override
  String get saveChanges => '변경 사항 저장';

  @override
  String get addToTodo => '목록에 추가';

  @override
  String get scheduleAndRepeat => '일정 설정 및 반복';

  @override
  String get repeatNone => '반복하지 않음';

  @override
  String get repeatWeekly => '매주';

  @override
  String get repeatMonthly => '매월';

  @override
  String get noDueDate => '날짜 없음';

  @override
  String get dueToday => '오늘';

  @override
  String get dueTomorrow => '내일';

  @override
  String get selectDate => '날짜 선택';

  @override
  String nextOccurrence(String date) {
    return '다음: $date';
  }

  @override
  String get weekdayField => '요일';

  @override
  String get dayOfMonthField => '월의 날';

  @override
  String dayOfMonthOption(int day) {
    return '$day일';
  }

  @override
  String get monthlyFallback => '그 날이 존재하지 않으면, 작업은 해당 달의 마지막 날로 이동합니다.';

  @override
  String get chooseTaskDate => '작업 날짜 선택';

  @override
  String get deleteTaskTitle => '이 작업을 삭제하시겠습니까?';

  @override
  String get deleteTaskContent => '이 작업은 되돌릴 수 없습니다. 다른 진행 상황에는 영향을 주지 않습니다.';

  @override
  String get keepTask => '남기기';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsIntro => 'Every ToDo를 나의 리듬에 맞춰 보세요.';

  @override
  String get appearance => '화면';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get language => '언어';

  @override
  String get languageSystem => '시스템';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => '동작 및 피드백';

  @override
  String get quickMode => '빠른 모드';

  @override
  String get quickModeDescription => '체크, 전환, 짧은 피드백 동작만 남깁니다.';

  @override
  String get haptics => '햅틱';

  @override
  String get hapticsDescription => '지원되는 기기에서 할 일을 완료할 때 부드럽게 진동합니다.';

  @override
  String get quickMotionStatus =>
      'MD3E 빠른 모션이 켜져 있어요. 완료의 만족감은 유지하면서 반응은 더 빠르게 보여 줍니다.';

  @override
  String get fullMotionStatus =>
      '전체 MD3E 모션이 켜져 있어요. 스프링, 색종이, 축하 피드백이 함께 나타납니다.';

  @override
  String get platforms => '크로스 플랫폼';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription => '하나의 Flutter 비즈니스 코어와 반응형 인터페이스.';

  @override
  String get webPlatformDescription =>
      '작업은 백엔드 서버 없이 브라우저 localStorage에 저장됩니다.';

  @override
  String get harmonyPlatformDescription =>
      '코어를 변경하지 않고 Flutter OHOS 툴체인을 통해 연결됨.';

  @override
  String get adapterBadge => '어댑터';

  @override
  String get navigation => '보기';

  @override
  String get watchTitle => '웨어러블';

  @override
  String get watchDescription => '더 큰 컨트롤과 빠른 작업 동작을 갖춘 시계용 적응형 레이아웃.';

  @override
  String get yesterday => '어제';

  @override
  String daysFromNow(int count) {
    return '$count일 후';
  }

  @override
  String daysAgo(int count) {
    return '$count일 전';
  }

  @override
  String get storageSaveFailed =>
      '변경 사항을 저장하지 못했어요. 할 일은 현재 세션에 남아 있으니 저장 공간을 확인하고 다시 시도해 주세요.';

  @override
  String get actionRetry => '다시 시도';

  @override
  String get storageLoadFailed => '저장된 할 일을 읽지 못했어요. 복구할 수 있도록 원본 데이터를 보존했습니다.';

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
  String get reminders => '알림';

  @override
  String get notificationsEnabled => '알림 사용';

  @override
  String get notificationsDescription => '모바일에서는 시스템 알림, 데스크톱에서는 앱 내 알림을 사용해요.';

  @override
  String get notificationLeadTime => '미리 알림';

  @override
  String get notificationLeadDescription => '예정된 시간보다 얼마나 먼저 알림을 보여 줄지 정해요.';

  @override
  String get notificationPermissionFailed =>
      '알림 권한이 허용되지 않았어요. 알림이 도착하지 않을 수 있어요.';

  @override
  String get dueTime => '시간';

  @override
  String get clearDueTime => '시간 지우기';

  @override
  String get estimatedDuration => '예상 소요 시간';

  @override
  String get minutesUnit => '분';

  @override
  String reminderMinutes(int minutes) {
    return '예상 $minutes분';
  }

  @override
  String get urgentTask => '긴급 할 일';

  @override
  String get urgentTaskDescription =>
      '높은 우선순위 작업은 긴급 알림을 사용하며 Android 접근성 인수와 데스크톱 전체 화면 알림을 지원합니다.';

  @override
  String get enableAccessibility => '접근성 전환 켜기';

  @override
  String get accessibilityEnabled => '접근성 전환 켜짐';

  @override
  String get urgentAccessibilityDescription =>
      'Every ToDo가 긴급 알림을 자동으로 열도록 허용해요. 긴급 할 일에만 사용해요.';

  @override
  String get urgentTakeoverTitle => '긴급 할 일';

  @override
  String get reminderOpen => '할 일 보기';

  @override
  String get reminderLater => '나중에';

  @override
  String get startNow => '지금 시작';

  @override
  String get deviceMismatchTitle => '기기 유형이 일치하지 않습니다';

  @override
  String get deviceMismatchPhoneBuild =>
      '이 빌드는 휴대폰과 태블릿용이므로 시계에서 실행할 수 없습니다. Wear OS 시계용 빌드를 설치하세요.';

  @override
  String get deviceMismatchWatchBuild =>
      '이 빌드는 Wear OS 시계용이며 이 기기에서 실행할 수 없습니다. 사용 중인 플랫폼의 표준 빌드를 설치하세요.';
}
