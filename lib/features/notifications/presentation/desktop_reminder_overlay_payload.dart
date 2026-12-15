import 'dart:convert';

class DesktopReminderOverlayPayload {
  const DesktopReminderOverlayPayload({
    required this.todoId,
    required this.heading,
    required this.title,
    required this.note,
    required this.detail,
    required this.primaryLabel,
    required this.laterLabel,
    required this.urgent,
    required this.dark,
    required this.quickAnimations,
    required this.isRtl,
  });

  final String todoId;
  final String heading;
  final String title;
  final String note;
  final String detail;
  final String primaryLabel;
  final String laterLabel;
  final bool urgent;
  final bool dark;
  final bool quickAnimations;
  final bool isRtl;

  String encode() => jsonEncode(toJson());

  Map<String, Object?> toJson() => <String, Object?>{
    'todoId': todoId,
    'heading': heading,
    'title': title,
    'note': note,
    'detail': detail,
    'primaryLabel': primaryLabel,
    'laterLabel': laterLabel,
    'urgent': urgent,
    'dark': dark,
    'quickAnimations': quickAnimations,
    'isRtl': isRtl,
  };

  static DesktopReminderOverlayPayload? tryDecode(String arguments) {
    try {
      final decoded = jsonDecode(arguments);
      if (decoded is! Map<String, dynamic>) return null;
      final todoId = decoded['todoId'];
      final heading = decoded['heading'];
      final title = decoded['title'];
      final note = decoded['note'];
      final detail = decoded['detail'];
      final primaryLabel = decoded['primaryLabel'];
      final laterLabel = decoded['laterLabel'];
      final urgent = decoded['urgent'];
      final dark = decoded['dark'];
      final quickAnimations = decoded['quickAnimations'];
      final isRtl = decoded['isRtl'];
      if (todoId is! String ||
          heading is! String ||
          title is! String ||
          note is! String ||
          detail is! String ||
          primaryLabel is! String ||
          laterLabel is! String ||
          urgent is! bool ||
          dark is! bool ||
          quickAnimations is! bool ||
          isRtl is! bool ||
          todoId.isEmpty) {
        return null;
      }
      return DesktopReminderOverlayPayload(
        todoId: todoId,
        heading: heading,
        title: title,
        note: note,
        detail: detail,
        primaryLabel: primaryLabel,
        laterLabel: laterLabel,
        urgent: urgent,
        dark: dark,
        quickAnimations: quickAnimations,
        isRtl: isRtl,
      );
    } on FormatException {
      return null;
    }
  }
}
