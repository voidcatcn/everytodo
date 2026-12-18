// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'Setiap hal kecil berarti.';

  @override
  String get actionCancel => 'Batal';

  @override
  String get actionDelete => 'Hapus';

  @override
  String get actionClose => 'Tutup';

  @override
  String get actionUndo => 'Urungkan';

  @override
  String get actionConfirm => 'Konfirmasi';

  @override
  String get navToday => 'Hari ini';

  @override
  String get navUpcoming => 'Akan datang';

  @override
  String get navAll => 'Semua';

  @override
  String get navCompleted => 'Selesai';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get tasksTodayTitle => 'Tugas hari ini';

  @override
  String get tasksUpcomingTitle => 'Tugas mendatang';

  @override
  String get tasksAllTitle => 'Semua tugas';

  @override
  String get tasksCompletedTitle => 'Tugas yang selesai';

  @override
  String get filteredResults => 'Hasil yang difilter';

  @override
  String resultCount(int count) {
    return 'Hasil: $count';
  }

  @override
  String get noScheduleToday => 'Tidak ada yang dijadwalkan untuk hari ini';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total selesai · $streak hari beruntun';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'Terjadwal: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'Belum selesai: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'Selesai: $count';
  }

  @override
  String get searchTasks => 'Cari tugas';

  @override
  String get collapseSearch => 'Tutup pencarian';

  @override
  String get newTask => 'Tugas baru';

  @override
  String get filterTasks => 'Saring tugas';

  @override
  String get collapseFilters => 'Tutup filter';

  @override
  String get moreActions => 'Lebih banyak tindakan';

  @override
  String get batchSelect => 'Pilih beberapa';

  @override
  String get searchTasksOrNotes => 'Cari tugas atau catatan';

  @override
  String get clearSearch => 'Bersihkan pencarian';

  @override
  String get filterAll => 'Semua';

  @override
  String get clearCategoryFilter => 'Hapus filter kategori';

  @override
  String get taskAdded => 'Ditambahkan ke daftar.';

  @override
  String get taskUpdated => 'Tugas diperbarui.';

  @override
  String get taskDeleted => 'Tugas dihapus.';

  @override
  String get exitSelection => 'Keluar dari mode pilih';

  @override
  String selectedCount(int count) {
    return 'Dipilih: $count';
  }

  @override
  String get selectAll => 'Pilih semua';

  @override
  String get deleteSelectedTasks => 'Hapus tugas yang dipilih';

  @override
  String deleteSelectedCount(int count) {
    return 'Hapus ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'Hapus tugas? ($count)';
  }

  @override
  String get deleteIrreversible => 'Tindakan ini tidak dapat dibatalkan.';

  @override
  String deletedTasksMessage(int count) {
    return 'Tugas yang dihapus: $count.';
  }

  @override
  String get allDoneToday => 'Semuanya untuk hari ini sudah selesai.';

  @override
  String get praiseCompleted => 'Selesai. Lanjutkan dengan ritmemu.';

  @override
  String get praiseSmallStep => 'Langkah kecil itu berarti.';

  @override
  String get praiseNiceWork => 'Kerja bagus. Pertahankan ritmemu.';

  @override
  String get praiseCrisp => 'Selesai dengan bersih.';

  @override
  String get praiseProgress => 'Hari ini bergerak maju sedikit lebih jauh.';

  @override
  String get emptyFilteredTitle => 'Tidak ada tugas yang cocok';

  @override
  String get emptyTodayTitle => 'Hari ini terasa ringan';

  @override
  String get emptyUpcomingTitle => 'Belum ada yang akan datang';

  @override
  String get emptyAllTitle => 'Tidak ada tugas yang terbuka';

  @override
  String get emptyCompletedTitle => 'Belum ada tugas yang selesai';

  @override
  String get emptyFilteredDescription =>
      'Coba kata kunci atau kategori yang berbeda.';

  @override
  String get emptyTodayDescription =>
      'Tambahkan satu hal kecil yang ingin kamu selesaikan hari ini.';

  @override
  String get emptyUpcomingDescription =>
      'Tulis apa yang ingin kamu lakukan nanti.';

  @override
  String get emptyAllDescription => 'Tambahkan tugas baru.';

  @override
  String get emptyCompletedDescription =>
      'Tugas yang telah Anda selesaikan akan muncul di sini.';

  @override
  String get clearFilters => 'Bersihkan filter';

  @override
  String get addTask => 'Tambahkan tugas';

  @override
  String get categoryInbox => 'Kotak masuk';

  @override
  String get categoryPersonal => 'Pribadi';

  @override
  String get categoryWork => 'Pekerjaan';

  @override
  String get categoryHealth => 'Kesehatan';

  @override
  String get categoryStudy => 'Belajar';

  @override
  String get priorityLow => 'Prioritas rendah';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityHigh => 'Prioritas tinggi';

  @override
  String get priorityBadge => 'Prioritas';

  @override
  String overdueDate(String date) {
    return 'Terlambat · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'Setiap $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'Setiap bulan pada hari $day';
  }

  @override
  String get editTask => 'Edit tugas';

  @override
  String get selectTask => 'Pilih tugas';

  @override
  String get deselectTask => 'Batal pilih tugas';

  @override
  String get markIncomplete => 'Tandai sebagai belum selesai';

  @override
  String get completeTask => 'Selesaikan tugas';

  @override
  String get addTaskHeading => 'Catat hal kecil';

  @override
  String get editTaskHeading => 'Edit tugas';

  @override
  String get addTaskSubtitle =>
      'Kamu tidak perlu melihat seluruh jalan, cukup langkah berikutnya.';

  @override
  String get editTaskSubtitle =>
      'Sesuaikan detail dengan kebutuhanmu sekarang.';

  @override
  String get taskTitleLabel => 'Apa yang perlu dilakukan?';

  @override
  String get taskTitleHint => 'Misalnya: atur catatan bacaan minggu ini';

  @override
  String get taskTitleValidation => 'Tulis tugasnya terlebih dahulu.';

  @override
  String get taskNoteLabel => 'Catatan (opsional)';

  @override
  String get taskNoteHint =>
      'Tinggalkan sedikit konteks untuk dirimu di masa depan.';

  @override
  String get taskCategoryField => 'Kategori';

  @override
  String get taskPriorityField => 'Prioritas';

  @override
  String get deleteTaskTooltip => 'Hapus tugas';

  @override
  String get saveChanges => 'Simpan perubahan';

  @override
  String get addToTodo => 'Tambahkan ke daftar';

  @override
  String get scheduleAndRepeat => 'Jadwalkan dan ulangi';

  @override
  String get repeatNone => 'Tidak mengulang';

  @override
  String get repeatWeekly => 'Mingguan';

  @override
  String get repeatMonthly => 'Bulanan';

  @override
  String get noDueDate => 'Tidak ada tanggal';

  @override
  String get dueToday => 'Hari ini';

  @override
  String get dueTomorrow => 'Besok';

  @override
  String get selectDate => 'Pilih tanggal';

  @override
  String nextOccurrence(String date) {
    return 'Berikutnya: $date';
  }

  @override
  String get weekdayField => 'Hari dalam minggu';

  @override
  String get dayOfMonthField => 'Hari dalam bulan';

  @override
  String dayOfMonthOption(int day) {
    return 'Hari $day';
  }

  @override
  String get monthlyFallback =>
      'Jika hari itu tidak ada, tugas akan dipindahkan ke hari terakhir bulan tersebut.';

  @override
  String get chooseTaskDate => 'Pilih tanggal tugas';

  @override
  String get deleteTaskTitle => 'Hapus tugas ini?';

  @override
  String get deleteTaskContent =>
      'Ini tidak dapat dibatalkan. Kemajuan lain Anda tidak akan terpengaruh.';

  @override
  String get keepTask => 'Pertahankan';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsIntro => 'Sesuaikan Every ToDo dengan ritmemu.';

  @override
  String get appearance => 'Tampilan';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystem => 'Sistem';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'Gerakan dan umpan balik';

  @override
  String get quickMode => 'Mode cepat';

  @override
  String get quickModeDescription =>
      'Pertahankan hanya animasi centang, pergantian, dan umpan balik singkat.';

  @override
  String get haptics => 'Haptik';

  @override
  String get hapticsDescription =>
      'Getaran lembut saat menyelesaikan tugas di perangkat yang didukung.';

  @override
  String get quickMotionStatus =>
      'Gerakan cepat MD3E aktif: umpan balik tetap tajam sementara penyelesaian tetap memuaskan.';

  @override
  String get fullMotionStatus =>
      'Gerakan MD3E penuh dinyalakan: pegas, konfeti, dan umpan balik perayaan muncul bersama.';

  @override
  String get platforms => 'Lintas platform';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'Satu inti Flutter dan satu antarmuka responsif.';

  @override
  String get webPlatformDescription =>
      'Tugas disimpan di localStorage browser tanpa server backend.';

  @override
  String get harmonyPlatformDescription =>
      'Terhubung melalui toolchain Flutter OHOS tanpa mengubah inti.';

  @override
  String get adapterBadge => 'Adaptor';

  @override
  String get navigation => 'Tampilan';

  @override
  String get watchTitle => 'Perangkat yang Dapat Dipakai';

  @override
  String get watchDescription =>
      'Tata letak adaptif untuk jam dengan kontrol lebih besar dan aksi tugas cepat.';

  @override
  String get yesterday => 'Kemarin';

  @override
  String daysFromNow(int count) {
    return '$count hari lagi';
  }

  @override
  String daysAgo(int count) {
    return '$count hari lalu';
  }

  @override
  String get storageSaveFailed =>
      'Perubahan tidak dapat disimpan. Tugasmu masih ada di sesi ini; periksa ruang penyimpanan lalu coba lagi.';

  @override
  String get actionRetry => 'Coba lagi';

  @override
  String get storageLoadFailed =>
      'Tugas tersimpan tidak dapat dibaca. Data asli telah dipertahankan untuk pemulihan.';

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
  String get reminders => 'Pengingat';

  @override
  String get notificationsEnabled => 'Aktifkan pengingat';

  @override
  String get notificationsDescription =>
      'Notifikasi sistem di ponsel dan peringatan dalam aplikasi di desktop.';

  @override
  String get notificationLeadTime => 'Ingatkan lebih awal';

  @override
  String get notificationLeadDescription =>
      'Mengatur seberapa awal pengingat muncul sebelum waktu yang direncanakan.';

  @override
  String get notificationPermissionFailed =>
      'Izin notifikasi tidak diberikan. Pengingat mungkin tidak terkirim.';

  @override
  String get dueTime => 'Waktu';

  @override
  String get clearDueTime => 'Hapus waktu';

  @override
  String get estimatedDuration => 'Perkiraan waktu';

  @override
  String get minutesUnit => 'mnt';

  @override
  String reminderMinutes(int minutes) {
    return 'Perkiraan $minutes mnt';
  }

  @override
  String get urgentTask => 'Tugas mendesak';

  @override
  String get urgentTaskDescription =>
      'Tugas prioritas tinggi memakai pengingat mendesak, termasuk pengambilalihan aksesibilitas Android dan peringatan layar penuh di desktop.';

  @override
  String get enableAccessibility => 'Aktifkan pengambilalihan aksesibilitas';

  @override
  String get accessibilityEnabled => 'Pengambilalihan aksesibilitas aktif';

  @override
  String get urgentAccessibilityDescription =>
      'Mengizinkan Every ToDo membuka pengingat mendesak secara otomatis. Hanya untuk tugas mendesak.';

  @override
  String get urgentTakeoverTitle => 'Tugas mendesak';

  @override
  String get reminderOpen => 'Lihat tugas';

  @override
  String get reminderLater => 'Nanti';

  @override
  String get startNow => 'Mulai sekarang';

  @override
  String get deviceMismatchTitle => 'Jenis perangkat tidak cocok';

  @override
  String get deviceMismatchPhoneBuild =>
      'Build ini untuk ponsel dan tablet serta tidak dapat berjalan di jam tangan. Pasang build jam tangan Wear OS.';

  @override
  String get deviceMismatchWatchBuild =>
      'Ini adalah build jam tangan Wear OS dan tidak dapat berjalan di perangkat ini. Pasang build standar untuk platform Anda.';
}
