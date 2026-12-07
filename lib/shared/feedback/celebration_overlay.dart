import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_motion.dart';

abstract final class CelebrationOverlay {
  static void show(
    BuildContext context, {
    required bool quick,
    required String message,
  }) {
    if (MediaQuery.disableAnimationsOf(context)) return;

    final overlay = Overlay.of(context, rootOverlay: true);
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (overlayContext) => _CelebrationLayer(
        quick: quick,
        message: message,
        onFinished: () {
          if (entry.mounted) entry.remove();
          entry.dispose();
        },
      ),
    );
    overlay.insert(entry);
  }
}

class _CelebrationLayer extends StatefulWidget {
  const _CelebrationLayer({
    required this.quick,
    required this.message,
    required this.onFinished,
  });

  final bool quick;
  final String message;
  final VoidCallback onFinished;

  @override
  State<_CelebrationLayer> createState() => _CelebrationLayerState();
}

class _CelebrationLayerState extends State<_CelebrationLayer>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  late final List<_Particle> _particles;

  @override
  void initState() {
    super.initState();
    final random = math.Random(DateTime.now().millisecondsSinceEpoch);
    final count = widget.quick ? 8 : 34;
    _particles = List<_Particle>.generate(count, (index) {
      return _Particle(
        angle: random.nextDouble() * math.pi * 2,
        distance:
            (widget.quick ? 36 : 90) +
            random.nextDouble() * (widget.quick ? 50 : 190),
        size: 3 + random.nextDouble() * (widget.quick ? 4 : 7),
        spin: (random.nextDouble() - 0.5) * 8,
        delay: random.nextDouble() * (widget.quick ? 0.08 : 0.22),
        colorIndex: index,
      );
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final motion = AppMotion.of(context);
    _controller = AnimationController(vsync: this, duration: motion.celebration)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) widget.onFinished();
      });
    _controller!.forward();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) return const SizedBox.shrink();

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          final t = controller.value;
          final fade = widget.quick
              ? (1 - Curves.easeIn.transform(t)).clamp(0.0, 1.0)
              : (1 -
                        Curves.easeInCubic.transform(
                          ((t - 0.55) / 0.45).clamp(0.0, 1.0),
                        ))
                    .clamp(0.0, 1.0);
          final scheme = Theme.of(context).colorScheme;

          return Opacity(
            opacity: fade,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _ParticlePainter(
                      progress: t,
                      particles: _particles,
                      colors: <Color>[
                        scheme.primary,
                        scheme.tertiary,
                        scheme.secondary,
                        scheme.error,
                        scheme.onPrimaryContainer,
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: const Alignment(0, -0.18),
                  child: Transform.scale(
                    scale: widget.quick
                        ? 1
                        : 0.75 +
                              Curves.easeOutBack.transform(
                                    (t / 0.45).clamp(0.0, 1.0),
                                  ) *
                                  0.25,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: widget.quick ? 12 : 20,
                        vertical: widget.quick ? 8 : 12,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.primary,
                        borderRadius: BorderRadius.circular(99),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: scheme.primary.withValues(alpha: 0.26),
                            blurRadius: 28,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.done_all_rounded,
                            color: scheme.onPrimary,
                            size: widget.quick ? 18 : 22,
                          ),
                          if (!widget.quick) ...[
                            const SizedBox(width: 9),
                            Text(
                              widget.message,
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(color: scheme.onPrimary),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Particle {
  const _Particle({
    required this.angle,
    required this.distance,
    required this.size,
    required this.spin,
    required this.delay,
    required this.colorIndex,
  });

  final double angle;
  final double distance;
  final double size;
  final double spin;
  final double delay;
  final int colorIndex;
}

class _ParticlePainter extends CustomPainter {
  const _ParticlePainter({
    required this.progress,
    required this.particles,
    required this.colors,
  });

  final double progress;
  final List<_Particle> particles;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(size.width / 2, size.height * 0.4);
    final haloProgress = Curves.easeOut.transform(
      (progress / 0.32).clamp(0.0, 1.0),
    );
    final haloPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..color = colors.first.withValues(alpha: (1 - haloProgress) * 0.28);
    canvas.drawCircle(origin, 18 + haloProgress * 58, haloPaint);

    for (final particle in particles) {
      final localProgress = ((progress - particle.delay) / (1 - particle.delay))
          .clamp(0.0, 1.0);
      if (localProgress == 0) continue;

      final eased = Curves.easeOutCubic.transform(localProgress);
      final gravity = 44 * localProgress * localProgress;
      final distance = particle.distance * eased;
      final position =
          origin +
          Offset(
            math.cos(particle.angle) * distance,
            math.sin(particle.angle) * distance + gravity,
          );
      final paint = Paint()
        ..color = colors[particle.colorIndex % colors.length].withValues(
          alpha: (1 - localProgress * 0.75).clamp(0.0, 1.0),
        );

      canvas.save();
      canvas.translate(position.dx, position.dy);
      canvas.rotate(particle.spin * localProgress);
      if (particle.colorIndex.isEven) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: particle.size * 1.7,
              height: particle.size * 0.72,
            ),
            const Radius.circular(2),
          ),
          paint,
        );
      } else {
        canvas.drawCircle(Offset.zero, particle.size * 0.55, paint);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
