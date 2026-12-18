// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'Каждая мелочь важна.';

  @override
  String get actionCancel => 'Отменить';

  @override
  String get actionDelete => 'Удалить';

  @override
  String get actionClose => 'Закрыть';

  @override
  String get actionUndo => 'Отменить действие';

  @override
  String get actionConfirm => 'Подтвердить';

  @override
  String get navToday => 'Сегодня';

  @override
  String get navUpcoming => 'Предстоящие';

  @override
  String get navAll => 'Все';

  @override
  String get navCompleted => 'Выполненные';

  @override
  String get navSettings => 'Настройки';

  @override
  String get tasksTodayTitle => 'Задачи на сегодня';

  @override
  String get tasksUpcomingTitle => 'Предстоящие задачи';

  @override
  String get tasksAllTitle => 'Все задачи';

  @override
  String get tasksCompletedTitle => 'Выполненные задачи';

  @override
  String get filteredResults => 'Отфильтрованные результаты';

  @override
  String resultCount(int count) {
    return 'Результаты: $count';
  }

  @override
  String get noScheduleToday => 'Ничего не запланировано на сегодня';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total выполнено · серия из $streak дней';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'Запланировано: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'Открыто: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'Выполнено: $count';
  }

  @override
  String get searchTasks => 'Поиск задач';

  @override
  String get collapseSearch => 'Закрыть поиск';

  @override
  String get newTask => 'Новая задача';

  @override
  String get filterTasks => 'Фильтровать задачи';

  @override
  String get collapseFilters => 'Закрыть фильтры';

  @override
  String get moreActions => 'Больше действий';

  @override
  String get batchSelect => 'Выбрать несколько';

  @override
  String get searchTasksOrNotes => 'Поиск задач или заметок';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get filterAll => 'Все';

  @override
  String get clearCategoryFilter => 'Очистить фильтр категорий';

  @override
  String get taskAdded => 'Добавлено в ваш список.';

  @override
  String get taskUpdated => 'Задача обновлена.';

  @override
  String get taskDeleted => 'Задача удалена.';

  @override
  String get exitSelection => 'Выйти из выбора';

  @override
  String selectedCount(int count) {
    return 'Выбрано: $count';
  }

  @override
  String get selectAll => 'Выбрать все';

  @override
  String get deleteSelectedTasks => 'Удалить выбранные задачи';

  @override
  String deleteSelectedCount(int count) {
    return 'Удалить ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'Удалить задачи? ($count)';
  }

  @override
  String get deleteIrreversible => 'Это нельзя отменить.';

  @override
  String deletedTasksMessage(int count) {
    return 'Удалённые задачи: $count.';
  }

  @override
  String get allDoneToday => 'Всё на сегодня сделано.';

  @override
  String get praiseCompleted => 'Готово. Продолжайте в своём темпе.';

  @override
  String get praiseSmallStep => 'Этот маленький шаг имеет значение.';

  @override
  String get praiseNiceWork => 'Отличная работа. Сохраняйте свой ритм.';

  @override
  String get praiseCrisp => 'Чисто выполнено.';

  @override
  String get praiseProgress => 'Сегодня вы продвинулись немного дальше.';

  @override
  String get emptyFilteredTitle => 'Подходящих заданий нет';

  @override
  String get emptyTodayTitle => 'Сегодня ощущается легко';

  @override
  String get emptyUpcomingTitle => 'Пока ничего не запланировано';

  @override
  String get emptyAllTitle => 'Нет открытых задач';

  @override
  String get emptyCompletedTitle => 'Пока нет выполненных задач';

  @override
  String get emptyFilteredDescription =>
      'Попробуйте другой поисковый запрос или категорию.';

  @override
  String get emptyTodayDescription =>
      'Добавьте одну маленькую задачу, которую вы хотите завершить сегодня.';

  @override
  String get emptyUpcomingDescription =>
      'Запишите, что вы хотите сделать позже.';

  @override
  String get emptyAllDescription => 'Добавить новую задачу.';

  @override
  String get emptyCompletedDescription =>
      'Завершённые задачи будут отображаться здесь.';

  @override
  String get clearFilters => 'Очистить фильтры';

  @override
  String get addTask => 'Добавить задачу';

  @override
  String get categoryInbox => 'Входящие';

  @override
  String get categoryPersonal => 'Личные';

  @override
  String get categoryWork => 'Работа';

  @override
  String get categoryHealth => 'Здоровье';

  @override
  String get categoryStudy => 'Учёба';

  @override
  String get priorityLow => 'Низкий приоритет';

  @override
  String get priorityNormal => 'Обычный';

  @override
  String get priorityHigh => 'Высокий приоритет';

  @override
  String get priorityBadge => 'Приоритет';

  @override
  String overdueDate(String date) {
    return 'Просрочено · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'Каждый $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'Ежемесячно в день $day';
  }

  @override
  String get editTask => 'Редактировать задачу';

  @override
  String get selectTask => 'Выбрать задачу';

  @override
  String get deselectTask => 'Снять выбор задачи';

  @override
  String get markIncomplete => 'Отметить как незавершённое';

  @override
  String get completeTask => 'Выполнить задачу';

  @override
  String get addTaskHeading => 'Запишите небольшое дело';

  @override
  String get editTaskHeading => 'Редактировать задачу';

  @override
  String get addTaskSubtitle =>
      'Не нужно видеть весь путь — достаточно следующего шага.';

  @override
  String get editTaskSubtitle =>
      'Настройте детали под то, что нужно вам сейчас.';

  @override
  String get taskTitleLabel => 'Что нужно сделать?';

  @override
  String get taskTitleHint =>
      'Например: организовать заметки для чтения этой недели';

  @override
  String get taskTitleValidation => 'Сначала запишите задачу.';

  @override
  String get taskNoteLabel => 'Заметки (необязательно)';

  @override
  String get taskNoteHint =>
      'Оставьте немного контекста для вашего будущего «я»';

  @override
  String get taskCategoryField => 'Категория';

  @override
  String get taskPriorityField => 'Приоритет';

  @override
  String get deleteTaskTooltip => 'Удалить задачу';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get addToTodo => 'Добавить в список';

  @override
  String get scheduleAndRepeat => 'Запланировать и повторить';

  @override
  String get repeatNone => 'Не повторяется';

  @override
  String get repeatWeekly => 'Еженедельно';

  @override
  String get repeatMonthly => 'Ежемесячно';

  @override
  String get noDueDate => 'Без даты';

  @override
  String get dueToday => 'Сегодня';

  @override
  String get dueTomorrow => 'Завтра';

  @override
  String get selectDate => 'Выбрать дату';

  @override
  String nextOccurrence(String date) {
    return 'Далее: $date';
  }

  @override
  String get weekdayField => 'День недели';

  @override
  String get dayOfMonthField => 'День месяца';

  @override
  String dayOfMonthOption(int day) {
    return 'День $day';
  }

  @override
  String get monthlyFallback =>
      'Если такого дня не существует, задача переносится на последний день месяца.';

  @override
  String get chooseTaskDate => 'Выберите дату задачи';

  @override
  String get deleteTaskTitle => 'Удалить эту задачу?';

  @override
  String get deleteTaskContent =>
      'Это нельзя отменить. Ваш прогресс в других задачах не будет затронут.';

  @override
  String get keepTask => 'Оставить';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsIntro => 'Настройте Every ToDo под свой ритм.';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get themeSystem => 'Система';

  @override
  String get themeLight => 'Светлый';

  @override
  String get themeDark => 'Темный';

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Система';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'Движение и обратная связь';

  @override
  String get quickMode => 'Быстрый режим';

  @override
  String get quickModeDescription =>
      'Оставьте только анимацию отметки, переключения и короткий отклик.';

  @override
  String get haptics => 'Гаптика';

  @override
  String get hapticsDescription =>
      'Лёгкая вибрация при завершении задачи на поддерживаемых устройствах.';

  @override
  String get quickMotionStatus =>
      'Быстрое движение MD3E включено: обратная связь остается четкой, а завершение — приятным.';

  @override
  String get fullMotionStatus =>
      'Полное MD3E движение включено: пружины, конфетти и праздничная обратная связь появляются вместе.';

  @override
  String get platforms => 'Кроссплатформенность';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'Одно ядро Flutter и один адаптивный интерфейс.';

  @override
  String get webPlatformDescription =>
      'Задачи сохраняются в localStorage браузера без серверной части.';

  @override
  String get harmonyPlatformDescription =>
      'Подключено через инструментальную цепочку Flutter OHOS без изменения ядра.';

  @override
  String get adapterBadge => 'Адаптер';

  @override
  String get navigation => 'Разделы';

  @override
  String get watchTitle => 'Носимые устройства';

  @override
  String get watchDescription =>
      'Адаптивный интерфейс для часов с крупными кнопками и быстрыми действиями.';

  @override
  String get yesterday => 'Вчера';

  @override
  String daysFromNow(int count) {
    return 'Через $count дней';
  }

  @override
  String daysAgo(int count) {
    return '$count дней назад';
  }

  @override
  String get storageSaveFailed =>
      'Не удалось сохранить изменения. Задачи всё ещё в этой сессии; проверьте хранилище и повторите попытку.';

  @override
  String get actionRetry => 'Повторить';

  @override
  String get storageLoadFailed =>
      'Не удалось прочитать сохранённые задачи. Исходные данные сохранены для восстановления.';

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
  String get reminders => 'Напоминания';

  @override
  String get notificationsEnabled => 'Включить напоминания';

  @override
  String get notificationsDescription =>
      'На мобильных — системные уведомления, на компьютере — напоминания внутри приложения.';

  @override
  String get notificationLeadTime => 'Напомнить заранее';

  @override
  String get notificationLeadDescription =>
      'Определяет, насколько раньше запланированного времени появится напоминание.';

  @override
  String get notificationPermissionFailed =>
      'Разрешение на уведомления не предоставлено. Напоминания могут не прийти.';

  @override
  String get dueTime => 'Время';

  @override
  String get clearDueTime => 'Убрать время';

  @override
  String get estimatedDuration => 'Ожидаемое время';

  @override
  String get minutesUnit => 'мин';

  @override
  String reminderMinutes(int minutes) {
    return 'Ожидается: $minutes мин';
  }

  @override
  String get urgentTask => 'Срочная задача';

  @override
  String get urgentTaskDescription =>
      'Задачи с высоким приоритетом используют срочные напоминания, включая перехват через специальные возможности Android и полноэкранные уведомления на компьютере.';

  @override
  String get enableAccessibility => 'Включить перехват через спец. возможности';

  @override
  String get accessibilityEnabled => 'Перехват через спец. возможности включён';

  @override
  String get urgentAccessibilityDescription =>
      'Разрешает Every ToDo автоматически открывать срочные напоминания. Используется только для срочных задач.';

  @override
  String get urgentTakeoverTitle => 'Срочная задача';

  @override
  String get reminderOpen => 'Открыть задачу';

  @override
  String get reminderLater => 'Позже';

  @override
  String get startNow => 'Начать сейчас';

  @override
  String get deviceMismatchTitle => 'Неподходящий тип устройства';

  @override
  String get deviceMismatchPhoneBuild =>
      'Эта сборка предназначена для телефонов и планшетов и не может работать на часах. Установите версию для Wear OS.';

  @override
  String get deviceMismatchWatchBuild =>
      'Это сборка для часов Wear OS, и она не может работать на этом устройстве. Установите стандартную версию для вашей платформы.';
}
