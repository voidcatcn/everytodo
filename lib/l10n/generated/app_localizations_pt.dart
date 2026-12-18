// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'Cada pequena coisa conta.';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionDelete => 'Excluir';

  @override
  String get actionClose => 'Fechar';

  @override
  String get actionUndo => 'Desfazer';

  @override
  String get actionConfirm => 'Confirmar';

  @override
  String get navToday => 'Hoje';

  @override
  String get navUpcoming => 'Próximos';

  @override
  String get navAll => 'Todas';

  @override
  String get navCompleted => 'Concluídos';

  @override
  String get navSettings => 'Configurações';

  @override
  String get tasksTodayTitle => 'Tarefas de hoje';

  @override
  String get tasksUpcomingTitle => 'Próximas tarefas';

  @override
  String get tasksAllTitle => 'Todas as tarefas';

  @override
  String get tasksCompletedTitle => 'Tarefas concluídas';

  @override
  String get filteredResults => 'Resultados filtrados';

  @override
  String resultCount(int count) {
    return 'Resultados: $count';
  }

  @override
  String get noScheduleToday => 'Nada agendado para hoje';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total concluídas · sequência de $streak dias';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'Agendadas: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'Em aberto: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'Concluídas: $count';
  }

  @override
  String get searchTasks => 'Pesquisar tarefas';

  @override
  String get collapseSearch => 'Fechar pesquisa';

  @override
  String get newTask => 'Nova tarefa';

  @override
  String get filterTasks => 'Filtrar tarefas';

  @override
  String get collapseFilters => 'Fechar filtros';

  @override
  String get moreActions => 'Mais ações';

  @override
  String get batchSelect => 'Selecionar múltiplos';

  @override
  String get searchTasksOrNotes => 'Pesquisar tarefas ou notas';

  @override
  String get clearSearch => 'Limpar pesquisa';

  @override
  String get filterAll => 'Todos';

  @override
  String get clearCategoryFilter => 'Limpar filtro de categoria';

  @override
  String get taskAdded => 'Adicionado à sua lista.';

  @override
  String get taskUpdated => 'Tarefa atualizada.';

  @override
  String get taskDeleted => 'Tarefa excluída.';

  @override
  String get exitSelection => 'Sair da seleção';

  @override
  String selectedCount(int count) {
    return 'Selecionadas: $count';
  }

  @override
  String get selectAll => 'Selecionar todos';

  @override
  String get deleteSelectedTasks => 'Excluir tarefas selecionadas';

  @override
  String deleteSelectedCount(int count) {
    return 'Excluir ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'Excluir tarefas? ($count)';
  }

  @override
  String get deleteIrreversible => 'Isso não pode ser desfeito.';

  @override
  String deletedTasksMessage(int count) {
    return 'Tarefas excluídas: $count.';
  }

  @override
  String get allDoneToday => 'Tudo para hoje está feito.';

  @override
  String get praiseCompleted => 'Feito. Continue no seu próprio ritmo.';

  @override
  String get praiseSmallStep => 'Esse pequeno passo conta.';

  @override
  String get praiseNiceWork => 'Bom trabalho. Mantenha seu ritmo.';

  @override
  String get praiseCrisp => 'Feito de forma limpa.';

  @override
  String get praiseProgress => 'Hoje avançou um pouco mais.';

  @override
  String get emptyFilteredTitle => 'Nenhuma tarefa correspondente';

  @override
  String get emptyTodayTitle => 'Hoje está leve';

  @override
  String get emptyUpcomingTitle => 'Ainda não há nada por vir';

  @override
  String get emptyAllTitle => 'Nenhuma tarefa em aberto';

  @override
  String get emptyCompletedTitle => 'Nenhuma tarefa concluída ainda';

  @override
  String get emptyFilteredDescription =>
      'Tente um termo de pesquisa ou categoria diferente.';

  @override
  String get emptyTodayDescription =>
      'Adicione uma pequena coisa que você quer terminar hoje.';

  @override
  String get emptyUpcomingDescription =>
      'Anote o que você quer fazer mais tarde.';

  @override
  String get emptyAllDescription => 'Adicionar uma nova tarefa.';

  @override
  String get emptyCompletedDescription =>
      'Suas tarefas concluídas aparecerão aqui.';

  @override
  String get clearFilters => 'Limpar filtros';

  @override
  String get addTask => 'Adicionar tarefa';

  @override
  String get categoryInbox => 'Caixa de entrada';

  @override
  String get categoryPersonal => 'Pessoal';

  @override
  String get categoryWork => 'Trabalho';

  @override
  String get categoryHealth => 'Saúde';

  @override
  String get categoryStudy => 'Estudo';

  @override
  String get priorityLow => 'Baixa prioridade';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityHigh => 'Alta prioridade';

  @override
  String get priorityBadge => 'Prioridade';

  @override
  String overdueDate(String date) {
    return 'Atrasado · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'Todo $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'Mensal no dia $day';
  }

  @override
  String get editTask => 'Editar tarefa';

  @override
  String get selectTask => 'Selecionar tarefa';

  @override
  String get deselectTask => 'Desmarcar tarefa';

  @override
  String get markIncomplete => 'Marcar como incompleto';

  @override
  String get completeTask => 'Completar tarefa';

  @override
  String get addTaskHeading => 'Anote algo pequeno';

  @override
  String get editTaskHeading => 'Editar tarefa';

  @override
  String get addTaskSubtitle =>
      'Você não precisa enxergar o caminho todo, só o próximo passo.';

  @override
  String get editTaskSubtitle =>
      'Ajuste os detalhes para se adequar ao que você precisa agora.';

  @override
  String get taskTitleLabel => 'O que precisa ser feito?';

  @override
  String get taskTitleHint =>
      'Por exemplo: organizar as notas de leitura desta semana';

  @override
  String get taskTitleValidation => 'Escreva uma tarefa primeiro.';

  @override
  String get taskNoteLabel => 'Notas (opcional)';

  @override
  String get taskNoteHint => 'Deixe um pouco de contexto para você no futuro';

  @override
  String get taskCategoryField => 'Categoria';

  @override
  String get taskPriorityField => 'Prioridade';

  @override
  String get deleteTaskTooltip => 'Excluir tarefa';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get addToTodo => 'Adicionar à lista';

  @override
  String get scheduleAndRepeat => 'Agendar e repetir';

  @override
  String get repeatNone => 'Não se repete';

  @override
  String get repeatWeekly => 'Semanal';

  @override
  String get repeatMonthly => 'Mensal';

  @override
  String get noDueDate => 'Sem data';

  @override
  String get dueToday => 'Hoje';

  @override
  String get dueTomorrow => 'Amanhã';

  @override
  String get selectDate => 'Escolher data';

  @override
  String nextOccurrence(String date) {
    return 'Próximo: $date';
  }

  @override
  String get weekdayField => 'Dia da semana';

  @override
  String get dayOfMonthField => 'Dia do mês';

  @override
  String dayOfMonthOption(int day) {
    return 'Dia $day';
  }

  @override
  String get monthlyFallback =>
      'Se esse dia não existir, a tarefa será movida para o último dia do mês.';

  @override
  String get chooseTaskDate => 'Escolher data da tarefa';

  @override
  String get deleteTaskTitle => 'Excluir esta tarefa?';

  @override
  String get deleteTaskContent =>
      'Isso não pode ser desfeito. Seu outro progresso não será afetado.';

  @override
  String get keepTask => 'Manter';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsIntro => 'Ajuste o Every ToDo ao seu ritmo.';

  @override
  String get appearance => 'Aparência';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'Movimento e feedback';

  @override
  String get quickMode => 'Modo rápido';

  @override
  String get quickModeDescription =>
      'Mantenha apenas a animação de marcação, troca e retorno breve.';

  @override
  String get haptics => 'Hápticos';

  @override
  String get hapticsDescription =>
      'Vibre suavemente ao concluir uma tarefa em dispositivos compatíveis.';

  @override
  String get quickMotionStatus =>
      'O movimento rápido MD3E está ativado: o feedback permanece nítido enquanto as conclusões continuam satisfatórias.';

  @override
  String get fullMotionStatus =>
      'O movimento completo do MD3E está ativado: molas, confetes e feedback de celebração aparecem juntos.';

  @override
  String get platforms => 'Multiplataforma';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'Um mesmo núcleo Flutter e uma interface responsiva.';

  @override
  String get webPlatformDescription =>
      'As tarefas são armazenadas no localStorage do navegador sem servidor backend.';

  @override
  String get harmonyPlatformDescription =>
      'Conectado através da cadeia de ferramentas Flutter OHOS sem alterar o núcleo.';

  @override
  String get adapterBadge => 'Adaptador';

  @override
  String get navigation => 'Visualizações';

  @override
  String get watchTitle => 'Dispositivos vestíveis';

  @override
  String get watchDescription =>
      'Layout adaptativo para relógios com controles maiores e ações rápidas.';

  @override
  String get yesterday => 'Ontem';

  @override
  String daysFromNow(int count) {
    return 'Daqui a $count dias';
  }

  @override
  String daysAgo(int count) {
    return 'Há $count dias';
  }

  @override
  String get storageSaveFailed =>
      'Não foi possível salvar as alterações. Suas tarefas ainda estão nesta sessão; verifique o armazenamento e tente novamente.';

  @override
  String get actionRetry => 'Tentar novamente';

  @override
  String get storageLoadFailed =>
      'Não foi possível ler as tarefas salvas. Os dados originais foram preservados para recuperação.';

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
  String get reminders => 'Lembretes';

  @override
  String get notificationsEnabled => 'Ativar lembretes';

  @override
  String get notificationsDescription =>
      'No celular, notificações do sistema; no computador, avisos dentro do app.';

  @override
  String get notificationLeadTime => 'Avisar com antecedência';

  @override
  String get notificationLeadDescription =>
      'Define com quanta antecedência o lembrete aparece antes do horário planejado.';

  @override
  String get notificationPermissionFailed =>
      'A permissão de notificações não foi concedida. Talvez os lembretes não sejam entregues.';

  @override
  String get dueTime => 'Hora';

  @override
  String get clearDueTime => 'Remover hora';

  @override
  String get estimatedDuration => 'Tempo estimado';

  @override
  String get minutesUnit => 'min';

  @override
  String reminderMinutes(int minutes) {
    return 'Tempo estimado: $minutes min';
  }

  @override
  String get urgentTask => 'Tarefa urgente';

  @override
  String get urgentTaskDescription =>
      'Tarefas de alta prioridade usam lembretes urgentes, incluindo a tomada de controle por acessibilidade do Android e alertas em tela cheia no desktop.';

  @override
  String get enableAccessibility =>
      'Ativar tomada de controle por acessibilidade';

  @override
  String get accessibilityEnabled =>
      'Tomada de controle por acessibilidade ativada';

  @override
  String get urgentAccessibilityDescription =>
      'Permite que o Every ToDo abra lembretes urgentes automaticamente. Usado apenas em tarefas urgentes.';

  @override
  String get urgentTakeoverTitle => 'Tarefa urgente';

  @override
  String get reminderOpen => 'Ver tarefa';

  @override
  String get reminderLater => 'Mais tarde';

  @override
  String get startNow => 'Começar agora';

  @override
  String get deviceMismatchTitle => 'Tipo de dispositivo incompatível';

  @override
  String get deviceMismatchPhoneBuild =>
      'Esta versão é para celulares e tablets e não pode ser executada em um relógio. Instale a versão para Wear OS.';

  @override
  String get deviceMismatchWatchBuild =>
      'Esta é a versão para relógio Wear OS e não pode ser executada neste dispositivo. Instale a versão padrão para a sua plataforma.';
}
