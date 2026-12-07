import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: 'Every ToDo',
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.primary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(size * 0.42),
                  topRight: Radius.circular(size * 0.18),
                  bottomRight: Radius.circular(size * 0.42),
                  bottomLeft: Radius.circular(size * 0.18),
                ),
              ),
              child: SizedBox.square(
                dimension: size,
                child: Icon(
                  Icons.done_rounded,
                  color: scheme.onPrimary,
                  size: size * 0.56,
                ),
              ),
            ),
            Positioned(
              right: -size * 0.08,
              top: -size * 0.08,
              child: Transform.rotate(
                angle: math.pi / 4,
                child: Container(
                  width: size * 0.24,
                  height: size * 0.24,
                  decoration: BoxDecoration(
                    color: scheme.tertiary,
                    borderRadius: BorderRadius.circular(size * 0.06),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BrandLockup extends StatelessWidget {
  const BrandLockup({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BrandMark(size: compact ? 36 : 42),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            'Every ToDo',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
            ),
          ),
        ),
      ],
    );
  }
}
