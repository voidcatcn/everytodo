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
            Material(
              color: scheme.primary,
              shape: MaterialShapeBorder(
                shape: MaterialShapes.cookie4Sided,
                squash: 1,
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
                child: Material(
                  color: scheme.tertiary,
                  shape: MaterialShapeBorder(
                    shape: MaterialShapes.diamond,
                    squash: 1,
                  ),
                  child: SizedBox.square(dimension: size * 0.24),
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
        BrandMark(size: compact ? 32 : 40),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            'Every ToDo',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleLarge,
          ),
        ),
      ],
    );
  }
}
