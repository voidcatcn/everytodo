import 'package:material_ui/material_ui.dart';

abstract final class CelebrationOverlay {
  static void show(
    BuildContext context, {
    required bool quick,
    required String message,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: quick ? Durations.short4 : Durations.long1,
      ),
    );
  }
}
