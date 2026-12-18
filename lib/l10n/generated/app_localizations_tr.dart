// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'Her küçük şey önemlidir.';

  @override
  String get actionCancel => 'İptal';

  @override
  String get actionDelete => 'Sil';

  @override
  String get actionClose => 'Kapat';

  @override
  String get actionUndo => 'Geri Al';

  @override
  String get actionConfirm => 'Onayla';

  @override
  String get navToday => 'Bugün';

  @override
  String get navUpcoming => 'Yaklaşan';

  @override
  String get navAll => 'Hepsi';

  @override
  String get navCompleted => 'Tamamlandı';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get tasksTodayTitle => 'Bugünün görevleri';

  @override
  String get tasksUpcomingTitle => 'Yaklaşan görevler';

  @override
  String get tasksAllTitle => 'Tüm görevler';

  @override
  String get tasksCompletedTitle => 'Tamamlanan görevler';

  @override
  String get filteredResults => 'Filtrelenmiş sonuçlar';

  @override
  String resultCount(int count) {
    return 'Sonuçlar: $count';
  }

  @override
  String get noScheduleToday => 'Bugün için planlanan hiçbir şey yok';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total tamamlandı · $streak günlük seri';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'Planlanan: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'Açık: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'Tamamlanan: $count';
  }

  @override
  String get searchTasks => 'Görevleri ara';

  @override
  String get collapseSearch => 'Aramayı kapat';

  @override
  String get newTask => 'Yeni görev';

  @override
  String get filterTasks => 'Görevleri filtrele';

  @override
  String get collapseFilters => 'Filtreleri kapat';

  @override
  String get moreActions => 'Daha fazla işlem';

  @override
  String get batchSelect => 'Birden fazla seç';

  @override
  String get searchTasksOrNotes => 'Görevleri veya notları ara';

  @override
  String get clearSearch => 'Aramayı temizle';

  @override
  String get filterAll => 'Hepsi';

  @override
  String get clearCategoryFilter => 'Kategori filtresini temizle';

  @override
  String get taskAdded => 'Listenize eklendi.';

  @override
  String get taskUpdated => 'Görev güncellendi.';

  @override
  String get taskDeleted => 'Görev silindi.';

  @override
  String get exitSelection => 'Seçimden çık';

  @override
  String selectedCount(int count) {
    return 'Seçilen: $count';
  }

  @override
  String get selectAll => 'Tümünü seç';

  @override
  String get deleteSelectedTasks => 'Seçili görevleri sil';

  @override
  String deleteSelectedCount(int count) {
    return 'Sil ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'Görevler silinsin mi? ($count)';
  }

  @override
  String get deleteIrreversible => 'Bu işlemi geri almak mümkün değildir.';

  @override
  String deletedTasksMessage(int count) {
    return 'Silinen görevler: $count.';
  }

  @override
  String get allDoneToday => 'Bugünlük her şey tamam.';

  @override
  String get praiseCompleted => 'Tamamlandı. Kendi hızında devam et.';

  @override
  String get praiseSmallStep => 'O küçük adım da değerli.';

  @override
  String get praiseNiceWork => 'Güzel iş. Ritmini koru.';

  @override
  String get praiseCrisp => 'Temizce yapıldı.';

  @override
  String get praiseProgress => 'Bugün biraz daha ilerleme kaydedildi.';

  @override
  String get emptyFilteredTitle => 'Eşleşen görev yok';

  @override
  String get emptyTodayTitle => 'Bugün gün hafif';

  @override
  String get emptyUpcomingTitle => 'Henüz yaklaşan bir şey yok';

  @override
  String get emptyAllTitle => 'Açık görev yok';

  @override
  String get emptyCompletedTitle => 'Henüz tamamlanmış görev yok';

  @override
  String get emptyFilteredDescription =>
      'Farklı bir arama terimi veya kategori deneyin.';

  @override
  String get emptyTodayDescription =>
      'Bugün bitirmek istediğiniz küçük bir şey ekleyin.';

  @override
  String get emptyUpcomingDescription =>
      'Daha sonra yapmak istediklerinizi yazın.';

  @override
  String get emptyAllDescription => 'Yeni bir görev ekle.';

  @override
  String get emptyCompletedDescription =>
      'Tamamladığınız görevler burada görünecek.';

  @override
  String get clearFilters => 'Filtreleri temizle';

  @override
  String get addTask => 'Görev ekle';

  @override
  String get categoryInbox => 'Gelen kutusu';

  @override
  String get categoryPersonal => 'Kişisel';

  @override
  String get categoryWork => 'İş';

  @override
  String get categoryHealth => 'Sağlık';

  @override
  String get categoryStudy => 'Çalışma';

  @override
  String get priorityLow => 'Düşük öncelik';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityHigh => 'Yüksek öncelik';

  @override
  String get priorityBadge => 'Öncelik';

  @override
  String overdueDate(String date) {
    return 'Gecikmiş · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'Her $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'Her ayın $day. günü';
  }

  @override
  String get editTask => 'Görevi düzenle';

  @override
  String get selectTask => 'Görevi seç';

  @override
  String get deselectTask => 'Görevin seçimini kaldır';

  @override
  String get markIncomplete => 'Tamamlanmamış olarak işaretle';

  @override
  String get completeTask => 'Görevi tamamla';

  @override
  String get addTaskHeading => 'Küçük bir şeyi not et';

  @override
  String get editTaskHeading => 'Görevi düzenle';

  @override
  String get addTaskSubtitle =>
      'Tüm yolu görmene gerek yok, sadece sonraki adım.';

  @override
  String get editTaskSubtitle => 'Şimdi ihtiyacına göre ayrıntıları düzenle.';

  @override
  String get taskTitleLabel => 'Ne yapılması gerekiyor?';

  @override
  String get taskTitleHint => 'Örneğin: Bu haftanın okuma notlarını düzenle';

  @override
  String get taskTitleValidation => 'Önce bir görev yazın.';

  @override
  String get taskNoteLabel => 'Notlar (opsiyonel)';

  @override
  String get taskNoteHint => 'Gelecekteki kendine biraz bağlam bırak.';

  @override
  String get taskCategoryField => 'Kategori';

  @override
  String get taskPriorityField => 'Öncelik';

  @override
  String get deleteTaskTooltip => 'Görevi sil';

  @override
  String get saveChanges => 'Değişiklikleri kaydet';

  @override
  String get addToTodo => 'Listeye ekle';

  @override
  String get scheduleAndRepeat => 'Planla ve tekrar et';

  @override
  String get repeatNone => 'Tekrar etmez';

  @override
  String get repeatWeekly => 'Haftalık';

  @override
  String get repeatMonthly => 'Aylık';

  @override
  String get noDueDate => 'Tarih yok';

  @override
  String get dueToday => 'Bugün';

  @override
  String get dueTomorrow => 'Yarın';

  @override
  String get selectDate => 'Tarih seç';

  @override
  String nextOccurrence(String date) {
    return 'Sonraki: $date';
  }

  @override
  String get weekdayField => 'Haftanın günü';

  @override
  String get dayOfMonthField => 'Ayın günü';

  @override
  String dayOfMonthOption(int day) {
    return 'Gün $day';
  }

  @override
  String get monthlyFallback =>
      'Eğer o gün mevcut değilse, görev ayın son gününe taşınır.';

  @override
  String get chooseTaskDate => 'Görev tarihini seçin';

  @override
  String get deleteTaskTitle => 'Bu görev silinsin mi?';

  @override
  String get deleteTaskContent =>
      'Bu geri alınamaz. Diğer ilerlemeniz etkilenmez.';

  @override
  String get keepTask => 'Koru';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsIntro => 'Every ToDo’yu ritmine göre ayarla.';

  @override
  String get appearance => 'Görünüm';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get language => 'Dil';

  @override
  String get languageSystem => 'Sistem';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'Hareket ve geri bildirim';

  @override
  String get quickMode => 'Hızlı mod';

  @override
  String get quickModeDescription =>
      'Sadece işaretleme, geçiş ve kısa geri bildirim hareketini koru.';

  @override
  String get haptics => 'Dokunsal geri bildirim';

  @override
  String get hapticsDescription =>
      'Desteklenen cihazlarda bir görevi tamamladığında hafif bir titreşim ver.';

  @override
  String get quickMotionStatus =>
      'MD3E hızlı hareket açık: tamamlamalar tatmin edici kalırken geri bildirim net kalır.';

  @override
  String get fullMotionStatus =>
      'Tam MD3E hareketi açık: yaylar, konfetiler ve kutlama geri bildirimi birlikte görünür.';

  @override
  String get platforms => 'Platformlar arası';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'Tek Flutter iş çekirdeği ve tek uyarlanabilir arayüz.';

  @override
  String get webPlatformDescription =>
      'Görevler, herhangi bir arka uç sunucu olmadan tarayıcı localStorage’ında saklanır.';

  @override
  String get harmonyPlatformDescription =>
      'Çekirdeği değiştirmeden Flutter OHOS araç zinciri üzerinden bağlanıldı.';

  @override
  String get adapterBadge => 'Adaptör';

  @override
  String get navigation => 'Görünümler';

  @override
  String get watchTitle => 'Giyilebilir Cihazlar';

  @override
  String get watchDescription =>
      'Daha büyük kontroller ve hızlı görev eylemleriyle saate uyumlu uyarlanabilir düzen.';

  @override
  String get yesterday => 'Dün';

  @override
  String daysFromNow(int count) {
    return '$count gün sonra';
  }

  @override
  String daysAgo(int count) {
    return '$count gün önce';
  }

  @override
  String get storageSaveFailed =>
      'Değişiklikler kaydedilemedi. Görevlerin bu oturumda duruyor; depolama alanını kontrol edip yeniden dene.';

  @override
  String get actionRetry => 'Tekrar Dene';

  @override
  String get storageLoadFailed =>
      'Kaydedilmiş görevler okunamadı. Özgün veriler kurtarma için korundu.';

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
  String get reminders => 'Hatırlatıcılar';

  @override
  String get notificationsEnabled => 'Hatırlatıcıları aç';

  @override
  String get notificationsDescription =>
      'Mobilde sistem bildirimleri, masaüstünde uygulama içi uyarılar kullanılır.';

  @override
  String get notificationLeadTime => 'Önceden bildir';

  @override
  String get notificationLeadDescription =>
      'Hatırlatıcının planlanan saatten ne kadar önce görüneceğini belirler.';

  @override
  String get notificationPermissionFailed =>
      'Bildirim izni verilmedi. Hatırlatıcılar ulaşmayabilir.';

  @override
  String get dueTime => 'Saat';

  @override
  String get clearDueTime => 'Saati kaldır';

  @override
  String get estimatedDuration => 'Tahmini süre';

  @override
  String get minutesUnit => 'dk';

  @override
  String reminderMinutes(int minutes) {
    return 'Tahmini $minutes dk';
  }

  @override
  String get urgentTask => 'Acil görev';

  @override
  String get urgentTaskDescription =>
      'Yüksek öncelikli görevler; Android erişilebilirlik devralması ve masaüstünde tam ekran uyarılar dahil olmak üzere acil hatırlatıcılar kullanır.';

  @override
  String get enableAccessibility => 'Erişilebilirlik devralmasını aç';

  @override
  String get accessibilityEnabled => 'Erişilebilirlik devralması açık';

  @override
  String get urgentAccessibilityDescription =>
      'Every ToDo’nun acil hatırlatıcıları otomatik açmasına izin verir. Yalnızca acil görevlerde kullanılır.';

  @override
  String get urgentTakeoverTitle => 'Acil görev';

  @override
  String get reminderOpen => 'Görevi gör';

  @override
  String get reminderLater => 'Daha sonra';

  @override
  String get startNow => 'Şimdi başla';

  @override
  String get deviceMismatchTitle => 'Cihaz türü uyuşmuyor';

  @override
  String get deviceMismatchPhoneBuild =>
      'Bu sürüm telefonlar ve tabletler içindir ve bir saatte çalışamaz. Wear OS saat sürümünü yükleyin.';

  @override
  String get deviceMismatchWatchBuild =>
      'Bu, Wear OS saat sürümüdür ve bu cihazda çalışamaz. Platformunuz için standart sürümü yükleyin.';
}
