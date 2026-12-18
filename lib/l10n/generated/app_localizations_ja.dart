// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => '小さなことも大事です。';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionDelete => '削除';

  @override
  String get actionClose => '閉じる';

  @override
  String get actionUndo => '元に戻す';

  @override
  String get actionConfirm => '確認';

  @override
  String get navToday => '今日';

  @override
  String get navUpcoming => '今後の予定';

  @override
  String get navAll => 'すべて';

  @override
  String get navCompleted => '完了済み';

  @override
  String get navSettings => '設定';

  @override
  String get tasksTodayTitle => '今日のタスク';

  @override
  String get tasksUpcomingTitle => '今後のタスク';

  @override
  String get tasksAllTitle => 'すべてのタスク';

  @override
  String get tasksCompletedTitle => '完了したタスク';

  @override
  String get filteredResults => 'フィルターされた結果';

  @override
  String resultCount(int count) {
    return '結果: $count';
  }

  @override
  String get noScheduleToday => '今日の予定はありません';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total 完了 · $streak 日連続';
  }

  @override
  String upcomingScheduledCount(int count) {
    return '予定: $count';
  }

  @override
  String openTaskCount(int count) {
    return '未完了: $count';
  }

  @override
  String completedRecordCount(int count) {
    return '完了済み: $count';
  }

  @override
  String get searchTasks => 'タスクを検索';

  @override
  String get collapseSearch => '検索を閉じる';

  @override
  String get newTask => '新しいタスク';

  @override
  String get filterTasks => 'タスクをフィルター';

  @override
  String get collapseFilters => 'フィルターを閉じる';

  @override
  String get moreActions => 'さらにアクション';

  @override
  String get batchSelect => '複数選択';

  @override
  String get searchTasksOrNotes => 'タスクまたはメモを検索';

  @override
  String get clearSearch => '検索をクリア';

  @override
  String get filterAll => 'すべて';

  @override
  String get clearCategoryFilter => 'カテゴリフィルターをクリア';

  @override
  String get taskAdded => 'リストに追加されました。';

  @override
  String get taskUpdated => 'タスクが更新されました。';

  @override
  String get taskDeleted => 'タスクが削除されました。';

  @override
  String get exitSelection => '選択を終了';

  @override
  String selectedCount(int count) {
    return '選択済み: $count';
  }

  @override
  String get selectAll => 'すべて選択';

  @override
  String get deleteSelectedTasks => '選択したタスクを削除';

  @override
  String deleteSelectedCount(int count) {
    return '削除 ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'タスクを削除しますか？ ($count)';
  }

  @override
  String get deleteIrreversible => 'これは元に戻せません。';

  @override
  String deletedTasksMessage(int count) {
    return '削除したタスク: $count件。';
  }

  @override
  String get allDoneToday => '今日の作業はすべて完了です。';

  @override
  String get praiseCompleted => '完了です。自分のペースで続けてください。';

  @override
  String get praiseSmallStep => 'その小さな一歩も大切です。';

  @override
  String get praiseNiceWork => 'よくやりました。リズムを保ってください。';

  @override
  String get praiseCrisp => 'きれいにできました。';

  @override
  String get praiseProgress => '今日も少し前進しました。';

  @override
  String get emptyFilteredTitle => '一致するタスクはありません';

  @override
  String get emptyTodayTitle => '今日は気分が軽い';

  @override
  String get emptyUpcomingTitle => 'まだ何も予定がない';

  @override
  String get emptyAllTitle => '未処理のタスクはなし';

  @override
  String get emptyCompletedTitle => 'まだ完了したタスクはなし';

  @override
  String get emptyFilteredDescription => '別の検索語やカテゴリを試してください。';

  @override
  String get emptyTodayDescription => '今日中に終わらせたい小さなことを1つ追加しましょう。';

  @override
  String get emptyUpcomingDescription => '後でやりたいことを書き留めてください。';

  @override
  String get emptyAllDescription => '新しいタスクを追加します。';

  @override
  String get emptyCompletedDescription => '完了したタスクはここに表示されます。';

  @override
  String get clearFilters => 'フィルターをクリア';

  @override
  String get addTask => 'タスクを追加';

  @override
  String get categoryInbox => '受信トレイ';

  @override
  String get categoryPersonal => '個人';

  @override
  String get categoryWork => '仕事';

  @override
  String get categoryHealth => '健康';

  @override
  String get categoryStudy => '勉強';

  @override
  String get priorityLow => '低優先';

  @override
  String get priorityNormal => '通常';

  @override
  String get priorityHigh => '高優先度';

  @override
  String get priorityBadge => '優先度';

  @override
  String overdueDate(String date) {
    return '期限切れ · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return '毎回 $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return '毎月 $day 日';
  }

  @override
  String get editTask => 'タスクを編集';

  @override
  String get selectTask => 'タスクを選択';

  @override
  String get deselectTask => 'タスクの選択を解除';

  @override
  String get markIncomplete => '未完了としてマーク';

  @override
  String get completeTask => 'タスクを完了する';

  @override
  String get addTaskHeading => '小さなことを書き留める';

  @override
  String get editTaskHeading => 'タスクを編集する';

  @override
  String get addTaskSubtitle => '先のことは考えすぎず、次の一歩だけ決めましょう。';

  @override
  String get editTaskSubtitle => '今の自分に合うように詳細を調整しましょう。';

  @override
  String get taskTitleLabel => '何をしますか？';

  @override
  String get taskTitleHint => '例：今週の読書ノートを整理する';

  @override
  String get taskTitleValidation => 'まずタスクを書き出してください。';

  @override
  String get taskNoteLabel => 'メモ（任意）';

  @override
  String get taskNoteHint => '未来の自分に少しヒントを残しましょう';

  @override
  String get taskCategoryField => 'カテゴリ';

  @override
  String get taskPriorityField => '優先度';

  @override
  String get deleteTaskTooltip => 'タスクを削除';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get addToTodo => 'リストに追加';

  @override
  String get scheduleAndRepeat => 'スケジュールと繰り返し';

  @override
  String get repeatNone => '繰り返さない';

  @override
  String get repeatWeekly => '毎週';

  @override
  String get repeatMonthly => '毎月';

  @override
  String get noDueDate => '日付なし';

  @override
  String get dueToday => '今日';

  @override
  String get dueTomorrow => '明日';

  @override
  String get selectDate => '日付を選択';

  @override
  String nextOccurrence(String date) {
    return '次回: $date';
  }

  @override
  String get weekdayField => '曜日';

  @override
  String get dayOfMonthField => '月の日付';

  @override
  String dayOfMonthOption(int day) {
    return '日 $day';
  }

  @override
  String get monthlyFallback => 'その日が存在しない場合、タスクは月の最終日に移動します。';

  @override
  String get chooseTaskDate => 'タスクの日付を選択';

  @override
  String get deleteTaskTitle => 'このタスクを削除しますか？';

  @override
  String get deleteTaskContent => 'これは元に戻せません。他の進行状況には影響しません。';

  @override
  String get keepTask => '残す';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsIntro => 'Every ToDoをあなたのリズムに合わせましょう。';

  @override
  String get appearance => '外観';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get language => '言語';

  @override
  String get languageSystem => 'システム';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'モーションとフィードバック';

  @override
  String get quickMode => 'クイックモード';

  @override
  String get quickModeDescription => 'チェック、切り替え、短いフィードバックの動きだけを残します。';

  @override
  String get haptics => '触覚フィードバック';

  @override
  String get hapticsDescription => '対応端末でタスクを完了したとき、軽く振動します。';

  @override
  String get quickMotionStatus =>
      'MD3Eのクイックモーションが有効です。完了の心地よさを保ちながら、反応はすばやく保たれます。';

  @override
  String get fullMotionStatus =>
      'MD3Eのフルモーションが有効です。バネ、紙吹雪、お祝いのフィードバックが一緒に表示されます。';

  @override
  String get platforms => 'クロスプラットフォーム';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription => '共通のFlutterビジネスコアとレスポンシブな画面。';

  @override
  String get webPlatformDescription =>
      'タスクはブラウザのlocalStorageに保存され、バックエンドサーバーはありません。';

  @override
  String get harmonyPlatformDescription => 'コアを変更せずにFlutter OHOSツールチェーンを通じて接続。';

  @override
  String get adapterBadge => 'アダプター';

  @override
  String get navigation => 'ビュー';

  @override
  String get watchTitle => 'ウェアラブル';

  @override
  String get watchDescription => '大きなコントロールとすばやいタスク操作を備えた、時計向けの適応レイアウト。';

  @override
  String get yesterday => '昨日';

  @override
  String daysFromNow(int count) {
    return '$count日後';
  }

  @override
  String daysAgo(int count) {
    return '$count日前';
  }

  @override
  String get storageSaveFailed =>
      '変更を保存できませんでした。タスクは現在のセッションに残っています。保存容量を確認して再試行してください。';

  @override
  String get actionRetry => '再試行';

  @override
  String get storageLoadFailed =>
      '保存されたタスクを読み取ることができませんでした。元のデータは復元用に保持されています。';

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
  String get reminders => 'リマインダー';

  @override
  String get notificationsEnabled => 'リマインダーを有効にする';

  @override
  String get notificationsDescription => 'モバイルではシステム通知、デスクトップではアプリ内アラートを使います。';

  @override
  String get notificationLeadTime => '事前に通知';

  @override
  String get notificationLeadDescription => '予定時刻よりどれだけ早くリマインダーを表示するかを設定します。';

  @override
  String get notificationPermissionFailed => '通知の許可がありません。リマインダーが届かない場合があります。';

  @override
  String get dueTime => '時刻';

  @override
  String get clearDueTime => '時刻をクリア';

  @override
  String get estimatedDuration => '予想所要時間';

  @override
  String get minutesUnit => '分';

  @override
  String reminderMinutes(int minutes) {
    return '予想 $minutes 分';
  }

  @override
  String get urgentTask => '緊急タスク';

  @override
  String get urgentTaskDescription =>
      '優先度「高」のタスクは緊急リマインダーを使用し、Android のアクセシビリティによる自動起動とデスクトップの全画面通知を利用できます。';

  @override
  String get enableAccessibility => 'アクセシビリティ接管を有効にする';

  @override
  String get accessibilityEnabled => 'アクセシビリティ接管は有効です';

  @override
  String get urgentAccessibilityDescription =>
      'Every ToDo が緊急リマインダーを自動で開くことを許可します。緊急タスクにのみ使われます。';

  @override
  String get urgentTakeoverTitle => '緊急タスク';

  @override
  String get reminderOpen => 'タスクを見る';

  @override
  String get reminderLater => 'あとで';

  @override
  String get startNow => '今すぐ始める';

  @override
  String get deviceMismatchTitle => 'デバイスの種類が一致しません';

  @override
  String get deviceMismatchPhoneBuild =>
      'これはスマートフォンとタブレット向けのビルドのため、時計では実行できません。Wear OS の時計向けビルドをインストールしてください。';

  @override
  String get deviceMismatchWatchBuild =>
      'これは Wear OS の時計向けビルドのため、このデバイスでは実行できません。お使いのプラットフォーム向けの標準ビルドをインストールしてください。';
}
