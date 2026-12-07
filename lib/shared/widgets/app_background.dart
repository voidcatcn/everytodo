import 'package:material_ui/material_ui.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = scheme.brightness == Brightness.dark;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surface,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color.alphaBlend(
              scheme.primaryContainer.withValues(alpha: dark ? 0.10 : 0.24),
              scheme.surface,
            ),
            scheme.surface,
            Color.alphaBlend(
              scheme.tertiaryContainer.withValues(alpha: dark ? 0.07 : 0.18),
              scheme.surface,
            ),
          ],
          stops: const <double>[0, 0.5, 1],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: -180,
            right: -120,
            child: _GlowOrb(
              size: 420,
              colors: <Color>[
                scheme.primary.withValues(alpha: dark ? 0.17 : 0.13),
                scheme.primary.withValues(alpha: 0),
              ],
            ),
          ),
          Positioned(
            bottom: -220,
            left: -140,
            child: _GlowOrb(
              size: 500,
              colors: <Color>[
                scheme.tertiary.withValues(alpha: dark ? 0.13 : 0.10),
                scheme.tertiary.withValues(alpha: 0),
              ],
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.colors});

  final double size;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox.square(
        dimension: size,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: colors),
          ),
        ),
      ),
    );
  }
}
