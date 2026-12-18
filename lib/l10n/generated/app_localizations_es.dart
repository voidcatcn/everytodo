// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'Cada pequeña cosa cuenta.';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionClose => 'Cerrar';

  @override
  String get actionUndo => 'Deshacer';

  @override
  String get actionConfirm => 'Confirmar';

  @override
  String get navToday => 'Hoy';

  @override
  String get navUpcoming => 'Próximos';

  @override
  String get navAll => 'Todos';

  @override
  String get navCompleted => 'Completados';

  @override
  String get navSettings => 'Configuración';

  @override
  String get tasksTodayTitle => 'Tareas de hoy';

  @override
  String get tasksUpcomingTitle => 'Próximas tareas';

  @override
  String get tasksAllTitle => 'Todas las tareas';

  @override
  String get tasksCompletedTitle => 'Tareas completadas';

  @override
  String get filteredResults => 'Resultados filtrados';

  @override
  String resultCount(int count) {
    return 'Resultados: $count';
  }

  @override
  String get noScheduleToday => 'Hoy no hay nada programado';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total completadas · racha de $streak días';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'Programadas: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'Abiertas: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'Completadas: $count';
  }

  @override
  String get searchTasks => 'Buscar tareas';

  @override
  String get collapseSearch => 'Cerrar búsqueda';

  @override
  String get newTask => 'Nueva tarea';

  @override
  String get filterTasks => 'Filtrar tareas';

  @override
  String get collapseFilters => 'Cerrar filtros';

  @override
  String get moreActions => 'Más acciones';

  @override
  String get batchSelect => 'Seleccionar varios';

  @override
  String get searchTasksOrNotes => 'Buscar tareas o notas';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get filterAll => 'Todos';

  @override
  String get clearCategoryFilter => 'Borrar filtro de categoría';

  @override
  String get taskAdded => 'Añadido a tu lista.';

  @override
  String get taskUpdated => 'Tarea actualizada.';

  @override
  String get taskDeleted => 'Tarea eliminada.';

  @override
  String get exitSelection => 'Salir de la selección';

  @override
  String selectedCount(int count) {
    return 'Seleccionadas: $count';
  }

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get deleteSelectedTasks => 'Eliminar tareas seleccionadas';

  @override
  String deleteSelectedCount(int count) {
    return 'Eliminar ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return '¿Eliminar tareas? ($count)';
  }

  @override
  String get deleteIrreversible => 'Esto no se puede deshacer.';

  @override
  String deletedTasksMessage(int count) {
    return 'Tareas eliminadas: $count.';
  }

  @override
  String get allDoneToday => 'Todo para hoy está hecho.';

  @override
  String get praiseCompleted => 'Hecho. Continúa a tu propio ritmo.';

  @override
  String get praiseSmallStep => 'Ese pequeño paso cuenta.';

  @override
  String get praiseNiceWork => 'Buen trabajo. Mantén tu ritmo.';

  @override
  String get praiseCrisp => 'Hecho con eficacia.';

  @override
  String get praiseProgress => 'Hoy se avanzó un poco más.';

  @override
  String get emptyFilteredTitle => 'No hay tareas coincidentes';

  @override
  String get emptyTodayTitle => 'Hoy se siente ligero';

  @override
  String get emptyUpcomingTitle => 'Aún no hay nada próximo';

  @override
  String get emptyAllTitle => 'No hay tareas abiertas';

  @override
  String get emptyCompletedTitle => 'Aún no hay tareas completadas';

  @override
  String get emptyFilteredDescription =>
      'Prueba con un término de búsqueda o categoría diferente.';

  @override
  String get emptyTodayDescription =>
      'Agrega una cosa pequeña que quieras terminar hoy.';

  @override
  String get emptyUpcomingDescription =>
      'Escribe lo que quieras hacer más tarde.';

  @override
  String get emptyAllDescription => 'Añadir una nueva tarea.';

  @override
  String get emptyCompletedDescription =>
      'Tus tareas completadas aparecerán aquí.';

  @override
  String get clearFilters => 'Borrar filtros';

  @override
  String get addTask => 'Añadir tarea';

  @override
  String get categoryInbox => 'Bandeja de entrada';

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get categoryWork => 'Trabajo';

  @override
  String get categoryHealth => 'Salud';

  @override
  String get categoryStudy => 'Estudio';

  @override
  String get priorityLow => 'Baja prioridad';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityHigh => 'Alta prioridad';

  @override
  String get priorityBadge => 'Prioridad';

  @override
  String overdueDate(String date) {
    return 'Atrasado · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'Cada $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'Mensualmente el día $day';
  }

  @override
  String get editTask => 'Editar tarea';

  @override
  String get selectTask => 'Seleccionar tarea';

  @override
  String get deselectTask => 'Deseleccionar tarea';

  @override
  String get markIncomplete => 'Marcar como incompleta';

  @override
  String get completeTask => 'Completar tarea';

  @override
  String get addTaskHeading => 'Anota algo pequeño';

  @override
  String get editTaskHeading => 'Editar tarea';

  @override
  String get addTaskSubtitle =>
      'No necesitas ver todo el camino, solo el siguiente paso.';

  @override
  String get editTaskSubtitle =>
      'Ajusta los detalles a lo que necesitas ahora.';

  @override
  String get taskTitleLabel => '¿Qué necesita hacerse?';

  @override
  String get taskTitleHint =>
      'Por ejemplo: organizar las notas de lectura de esta semana';

  @override
  String get taskTitleValidation => 'Escribe primero una tarea.';

  @override
  String get taskNoteLabel => 'Notas (opcional)';

  @override
  String get taskNoteHint => 'Deja un poco de contexto para tu yo futuro';

  @override
  String get taskCategoryField => 'Categoría';

  @override
  String get taskPriorityField => 'Prioridad';

  @override
  String get deleteTaskTooltip => 'Eliminar tarea';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get addToTodo => 'Agregar a la lista';

  @override
  String get scheduleAndRepeat => 'Programar y repetir';

  @override
  String get repeatNone => 'No se repite';

  @override
  String get repeatWeekly => 'Semanal';

  @override
  String get repeatMonthly => 'Mensual';

  @override
  String get noDueDate => 'Sin fecha';

  @override
  String get dueToday => 'Hoy';

  @override
  String get dueTomorrow => 'Mañana';

  @override
  String get selectDate => 'Elegir fecha';

  @override
  String nextOccurrence(String date) {
    return 'Siguiente: $date';
  }

  @override
  String get weekdayField => 'Día de la semana';

  @override
  String get dayOfMonthField => 'Día del mes';

  @override
  String dayOfMonthOption(int day) {
    return 'Día $day';
  }

  @override
  String get monthlyFallback =>
      'Si ese día no existe, la tarea se mueve al último día del mes.';

  @override
  String get chooseTaskDate => 'Elegir fecha de la tarea';

  @override
  String get deleteTaskTitle => '¿Eliminar esta tarea?';

  @override
  String get deleteTaskContent =>
      'Esto no se puede deshacer. Tu otro progreso no se verá afectado.';

  @override
  String get keepTask => 'Mantener';

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get settingsIntro => 'Ajusta Every ToDo a tu ritmo.';

  @override
  String get appearance => 'Apariencia';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'Movimiento y retroalimentación';

  @override
  String get quickMode => 'Modo rápido';

  @override
  String get quickModeDescription =>
      'Conserva solo la animación de marcado, cambio y respuesta breve.';

  @override
  String get haptics => 'Hápticos';

  @override
  String get hapticsDescription =>
      'Vibra suavemente al completar una tarea en dispositivos compatibles.';

  @override
  String get quickMotionStatus =>
      'El movimiento rápido MD3E está activado: la retroalimentación se mantiene nítida mientras las finalizaciones siguen siendo satisfactorias.';

  @override
  String get fullMotionStatus =>
      'El movimiento completo MD3E está activado: muelles, confeti y retroalimentación de celebración aparecen juntos.';

  @override
  String get platforms => 'Multiplataforma';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'Un mismo núcleo Flutter y una interfaz adaptable.';

  @override
  String get webPlatformDescription =>
      'Las tareas se almacenan en el localStorage del navegador sin servidor backend.';

  @override
  String get harmonyPlatformDescription =>
      'Conectado a través del conjunto de herramientas Flutter OHOS sin cambiar el núcleo.';

  @override
  String get adapterBadge => 'Adaptador';

  @override
  String get navigation => 'Vistas';

  @override
  String get watchTitle => 'Dispositivos portátiles';

  @override
  String get watchDescription =>
      'Diseño adaptativo para relojes con controles más grandes y acciones rápidas.';

  @override
  String get yesterday => 'Ayer';

  @override
  String daysFromNow(int count) {
    return 'Dentro de $count días';
  }

  @override
  String daysAgo(int count) {
    return 'Hace $count días';
  }

  @override
  String get storageSaveFailed =>
      'No se pudieron guardar los cambios. Tus tareas siguen en esta sesión; revisa el almacenamiento y vuelve a intentarlo.';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get storageLoadFailed =>
      'No se pudieron leer las tareas guardadas. Los datos originales se conservaron para poder recuperarlos.';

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
  String get reminders => 'Recordatorios';

  @override
  String get notificationsEnabled => 'Activar recordatorios';

  @override
  String get notificationsDescription =>
      'En móvil se usan notificaciones del sistema; en escritorio, avisos dentro de la app.';

  @override
  String get notificationLeadTime => 'Avisar con antelación';

  @override
  String get notificationLeadDescription =>
      'Controla con cuánta antelación aparece el recordatorio antes de la hora prevista.';

  @override
  String get notificationPermissionFailed =>
      'No se concedió permiso para notificaciones. Es posible que los recordatorios no lleguen.';

  @override
  String get dueTime => 'Hora';

  @override
  String get clearDueTime => 'Borrar hora';

  @override
  String get estimatedDuration => 'Tiempo estimado';

  @override
  String get minutesUnit => 'min';

  @override
  String reminderMinutes(int minutes) {
    return 'Tiempo estimado: $minutes min';
  }

  @override
  String get urgentTask => 'Tarea urgente';

  @override
  String get urgentTaskDescription =>
      'Las tareas de alta prioridad usan recordatorios urgentes, incluida la toma de control por accesibilidad de Android y los avisos a pantalla completa en escritorio.';

  @override
  String get enableAccessibility => 'Activar toma de control por accesibilidad';

  @override
  String get accessibilityEnabled =>
      'Toma de control por accesibilidad activada';

  @override
  String get urgentAccessibilityDescription =>
      'Permite que Every ToDo abra recordatorios urgentes automáticamente. Solo se usa en tareas urgentes.';

  @override
  String get urgentTakeoverTitle => 'Tarea urgente';

  @override
  String get reminderOpen => 'Ver tarea';

  @override
  String get reminderLater => 'Más tarde';

  @override
  String get startNow => 'Empezar ahora';

  @override
  String get deviceMismatchTitle => 'Tipo de dispositivo incompatible';

  @override
  String get deviceMismatchPhoneBuild =>
      'Esta versión es para teléfonos y tabletas y no puede ejecutarse en un reloj. Instala la versión para Wear OS.';

  @override
  String get deviceMismatchWatchBuild =>
      'Esta es la versión para relojes Wear OS y no puede ejecutarse en este dispositivo. Instala la versión estándar para tu plataforma.';
}
