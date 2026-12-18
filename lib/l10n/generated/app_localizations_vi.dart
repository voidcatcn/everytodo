// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Every ToDo';

  @override
  String get appTagline => 'Mọi điều nhỏ đều quan trọng.';

  @override
  String get actionCancel => 'Hủy';

  @override
  String get actionDelete => 'Xóa';

  @override
  String get actionClose => 'Đóng';

  @override
  String get actionUndo => 'Hoàn tác';

  @override
  String get actionConfirm => 'Xác nhận';

  @override
  String get navToday => 'Hôm nay';

  @override
  String get navUpcoming => 'Sắp tới';

  @override
  String get navAll => 'Tất cả';

  @override
  String get navCompleted => 'Đã hoàn thành';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get tasksTodayTitle => 'Công việc hôm nay';

  @override
  String get tasksUpcomingTitle => 'Công việc sắp tới';

  @override
  String get tasksAllTitle => 'Tất cả công việc';

  @override
  String get tasksCompletedTitle => 'Công việc đã hoàn thành';

  @override
  String get filteredResults => 'Kết quả đã lọc';

  @override
  String resultCount(int count) {
    return 'Kết quả: $count';
  }

  @override
  String get noScheduleToday => 'Không có lịch trình cho hôm nay';

  @override
  String todayProgressSummary(int completed, int total, int streak) {
    return '$completed/$total đã xong · chuỗi $streak ngày';
  }

  @override
  String upcomingScheduledCount(int count) {
    return 'Đã lên lịch: $count';
  }

  @override
  String openTaskCount(int count) {
    return 'Chưa xong: $count';
  }

  @override
  String completedRecordCount(int count) {
    return 'Đã xong: $count';
  }

  @override
  String get searchTasks => 'Tìm công việc';

  @override
  String get collapseSearch => 'Đóng tìm kiếm';

  @override
  String get newTask => 'Công việc mới';

  @override
  String get filterTasks => 'Lọc công việc';

  @override
  String get collapseFilters => 'Đóng bộ lọc';

  @override
  String get moreActions => 'Thêm thao tác';

  @override
  String get batchSelect => 'Chọn nhiều';

  @override
  String get searchTasksOrNotes => 'Tìm công việc hoặc ghi chú';

  @override
  String get clearSearch => 'Xóa tìm kiếm';

  @override
  String get filterAll => 'Tất cả';

  @override
  String get clearCategoryFilter => 'Xóa bộ lọc danh mục';

  @override
  String get taskAdded => 'Đã thêm vào danh sách.';

  @override
  String get taskUpdated => 'Công việc đã được cập nhật.';

  @override
  String get taskDeleted => 'Công việc đã bị xóa.';

  @override
  String get exitSelection => 'Thoát lựa chọn';

  @override
  String selectedCount(int count) {
    return 'Đã chọn: $count';
  }

  @override
  String get selectAll => 'Chọn tất cả';

  @override
  String get deleteSelectedTasks => 'Xóa các công việc đã chọn';

  @override
  String deleteSelectedCount(int count) {
    return 'Xóa ($count)';
  }

  @override
  String deleteTasksTitle(int count) {
    return 'Xóa các công việc? ($count)';
  }

  @override
  String get deleteIrreversible => 'Điều này không thể hoàn tác.';

  @override
  String deletedTasksMessage(int count) {
    return 'Đã xóa $count công việc.';
  }

  @override
  String get allDoneToday => 'Mọi việc cho hôm nay đã xong.';

  @override
  String get praiseCompleted => 'Xong. Hãy tiếp tục theo nhịp của bạn.';

  @override
  String get praiseSmallStep => 'Bước nhỏ đó cũng đáng kể.';

  @override
  String get praiseNiceWork => 'Làm tốt lắm. Giữ nhịp điệu của bạn.';

  @override
  String get praiseCrisp => 'Thực hiện sạch sẽ.';

  @override
  String get praiseProgress => 'Hôm nay tiến lên thêm một chút.';

  @override
  String get emptyFilteredTitle => 'Không có công việc phù hợp';

  @override
  String get emptyTodayTitle => 'Hôm nay cảm thấy nhẹ nhàng';

  @override
  String get emptyUpcomingTitle => 'Chưa có việc nào sắp tới';

  @override
  String get emptyAllTitle => 'Không còn công việc nào';

  @override
  String get emptyCompletedTitle => 'Chưa có công việc nào hoàn thành';

  @override
  String get emptyFilteredDescription =>
      'Hãy thử một từ khóa hoặc danh mục khác.';

  @override
  String get emptyTodayDescription =>
      'Thêm một việc nhỏ bạn muốn hoàn thành hôm nay.';

  @override
  String get emptyUpcomingDescription => 'Viết ra những gì bạn muốn làm sau.';

  @override
  String get emptyAllDescription => 'Thêm một công việc mới.';

  @override
  String get emptyCompletedDescription =>
      'Các công việc bạn đã hoàn thành sẽ hiển thị ở đây.';

  @override
  String get clearFilters => 'Xóa bộ lọc';

  @override
  String get addTask => 'Thêm công việc';

  @override
  String get categoryInbox => 'Hộp thư đến';

  @override
  String get categoryPersonal => 'Cá nhân';

  @override
  String get categoryWork => 'Công việc';

  @override
  String get categoryHealth => 'Sức khỏe';

  @override
  String get categoryStudy => 'Học tập';

  @override
  String get priorityLow => 'Ưu tiên thấp';

  @override
  String get priorityNormal => 'Bình thường';

  @override
  String get priorityHigh => 'Ưu tiên cao';

  @override
  String get priorityBadge => 'Ưu tiên';

  @override
  String overdueDate(String date) {
    return 'Quá hạn · $date';
  }

  @override
  String recurrenceWeekly(String weekday) {
    return 'Mỗi $weekday';
  }

  @override
  String recurrenceMonthly(int day) {
    return 'Hàng tháng vào ngày $day';
  }

  @override
  String get editTask => 'Chỉnh sửa nhiệm vụ';

  @override
  String get selectTask => 'Chọn nhiệm vụ';

  @override
  String get deselectTask => 'Bỏ chọn nhiệm vụ';

  @override
  String get markIncomplete => 'Đánh dấu là chưa hoàn thành';

  @override
  String get completeTask => 'Hoàn thành công việc';

  @override
  String get addTaskHeading => 'Ghi lại một việc nhỏ';

  @override
  String get editTaskHeading => 'Chỉnh sửa nhiệm vụ';

  @override
  String get addTaskSubtitle =>
      'Bạn không cần thấy cả con đường, chỉ cần bước tiếp theo.';

  @override
  String get editTaskSubtitle =>
      'Điều chỉnh thông tin cho phù hợp với nhu cầu hiện tại.';

  @override
  String get taskTitleLabel => 'Bạn cần làm gì?';

  @override
  String get taskTitleHint => 'Ví dụ: sắp xếp các ghi chú đọc tuần này';

  @override
  String get taskTitleValidation => 'Hãy viết một công việc trước.';

  @override
  String get taskNoteLabel => 'Ghi chú (tùy chọn)';

  @override
  String get taskNoteHint => 'Để lại một chút bối cảnh cho chính bạn sau này.';

  @override
  String get taskCategoryField => 'Danh mục';

  @override
  String get taskPriorityField => 'Ưu tiên';

  @override
  String get deleteTaskTooltip => 'Xóa công việc';

  @override
  String get saveChanges => 'Lưu thay đổi';

  @override
  String get addToTodo => 'Thêm vào danh sách';

  @override
  String get scheduleAndRepeat => 'Lên lịch và lặp lại';

  @override
  String get repeatNone => 'Không lặp lại';

  @override
  String get repeatWeekly => 'Hàng tuần';

  @override
  String get repeatMonthly => 'Hàng tháng';

  @override
  String get noDueDate => 'Không có ngày';

  @override
  String get dueToday => 'Hôm nay';

  @override
  String get dueTomorrow => 'Ngày mai';

  @override
  String get selectDate => 'Chọn ngày';

  @override
  String nextOccurrence(String date) {
    return 'Tiếp: $date';
  }

  @override
  String get weekdayField => 'Thứ trong tuần';

  @override
  String get dayOfMonthField => 'Ngày trong tháng';

  @override
  String dayOfMonthOption(int day) {
    return 'Ngày $day';
  }

  @override
  String get monthlyFallback =>
      'Nếu ngày đó không tồn tại, nhiệm vụ sẽ chuyển sang ngày cuối cùng của tháng.';

  @override
  String get chooseTaskDate => 'Chọn ngày nhiệm vụ';

  @override
  String get deleteTaskTitle => 'Xóa công việc này?';

  @override
  String get deleteTaskContent =>
      'Điều này không thể hoàn tác. Tiến trình khác của bạn sẽ không bị ảnh hưởng.';

  @override
  String get keepTask => 'Giữ lại';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsIntro => 'Điều chỉnh Every ToDo theo nhịp của bạn.';

  @override
  String get appearance => 'Giao diện';

  @override
  String get themeSystem => 'Hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Hệ thống';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get motionAndFeedback => 'Chuyển động và phản hồi';

  @override
  String get quickMode => 'Chế độ nhanh';

  @override
  String get quickModeDescription =>
      'Chỉ giữ chuyển động đánh dấu, chuyển đổi và phản hồi ngắn.';

  @override
  String get haptics => 'Phản hồi xúc giác';

  @override
  String get hapticsDescription =>
      'Rung nhẹ khi hoàn thành công việc trên thiết bị hỗ trợ.';

  @override
  String get quickMotionStatus =>
      'Chế độ chuyển động nhanh MD3E đang bật: phản hồi vẫn rõ ràng trong khi hoàn thành vẫn thỏa mãn.';

  @override
  String get fullMotionStatus =>
      'Chuyển động MD3E đầy đủ được bật: lò xo, pháo giấy và phản hồi lễ hội xuất hiện cùng nhau.';

  @override
  String get platforms => 'Đa nền tảng';

  @override
  String get sharedPlatformsTitle => 'Android · iOS · macOS · Linux · Windows';

  @override
  String get sharedPlatformsDescription =>
      'Một lõi Flutter và một giao diện thích ứng.';

  @override
  String get webPlatformDescription =>
      'Các tác vụ được lưu trữ trong localStorage của trình duyệt mà không cần máy chủ backend.';

  @override
  String get harmonyPlatformDescription =>
      'Kết nối thông qua bộ công cụ Flutter OHOS mà không thay đổi lõi.';

  @override
  String get adapterBadge => 'Bộ điều hợp';

  @override
  String get navigation => 'Chế độ xem';

  @override
  String get watchTitle => 'Thiết bị đeo';

  @override
  String get watchDescription =>
      'Bố cục thích ứng cho đồng hồ với nút lớn hơn và thao tác công việc nhanh.';

  @override
  String get yesterday => 'Hôm qua';

  @override
  String daysFromNow(int count) {
    return '$count ngày nữa';
  }

  @override
  String daysAgo(int count) {
    return '$count ngày trước';
  }

  @override
  String get storageSaveFailed =>
      'Không thể lưu thay đổi. Công việc vẫn còn trong phiên này; hãy kiểm tra dung lượng lưu trữ và thử lại.';

  @override
  String get actionRetry => 'Thử lại';

  @override
  String get storageLoadFailed =>
      'Không thể đọc công việc đã lưu. Dữ liệu gốc đã được giữ lại để khôi phục.';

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
  String get reminders => 'Nhắc việc';

  @override
  String get notificationsEnabled => 'Bật nhắc việc';

  @override
  String get notificationsDescription =>
      'Dùng thông báo hệ thống trên di động và cảnh báo trong ứng dụng trên máy tính.';

  @override
  String get notificationLeadTime => 'Nhắc trước';

  @override
  String get notificationLeadDescription =>
      'Điều chỉnh thời gian xuất hiện nhắc việc trước thời điểm đã lên lịch.';

  @override
  String get notificationPermissionFailed =>
      'Quyền thông báo chưa được cấp. Nhắc việc có thể không đến.';

  @override
  String get dueTime => 'Giờ';

  @override
  String get clearDueTime => 'Xóa giờ';

  @override
  String get estimatedDuration => 'Thời gian dự kiến';

  @override
  String get minutesUnit => 'phút';

  @override
  String reminderMinutes(int minutes) {
    return 'Dự kiến $minutes phút';
  }

  @override
  String get urgentTask => 'Công việc khẩn cấp';

  @override
  String get urgentTaskDescription =>
      'Công việc có ưu tiên cao dùng nhắc việc khẩn cấp, gồm tiếp quản bằng trợ năng Android và cảnh báo toàn màn hình trên máy tính.';

  @override
  String get enableAccessibility => 'Bật tiếp quản bằng trợ năng';

  @override
  String get accessibilityEnabled => 'Đã bật tiếp quản bằng trợ năng';

  @override
  String get urgentAccessibilityDescription =>
      'Cho phép Every ToDo tự mở nhắc việc khẩn cấp. Chỉ dùng cho công việc khẩn cấp.';

  @override
  String get urgentTakeoverTitle => 'Công việc khẩn cấp';

  @override
  String get reminderOpen => 'Xem công việc';

  @override
  String get reminderLater => 'Để sau';

  @override
  String get startNow => 'Bắt đầu ngay';

  @override
  String get deviceMismatchTitle => 'Loại thiết bị không khớp';

  @override
  String get deviceMismatchPhoneBuild =>
      'Bản dựng này dành cho điện thoại và máy tính bảng, không thể chạy trên đồng hồ. Hãy cài đặt bản dựng đồng hồ Wear OS.';

  @override
  String get deviceMismatchWatchBuild =>
      'Đây là bản dựng đồng hồ Wear OS và không thể chạy trên thiết bị này. Hãy cài đặt bản dựng tiêu chuẩn cho nền tảng của bạn.';
}
