import 'package:material_ui/material_ui.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            scheme.surfaceContainerLow,
            scheme.surface,
            scheme.surface,
          ],
          stops: const <double>[0, 0.42, 1],
        ),
      ),
      child: child,
    );
  }
}
