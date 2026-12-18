import 'dart:math' as math;

import 'package:flutter/widgets.dart';

@immutable
class AppLayoutMetrics {
  const AppLayoutMetrics({
    required this.isWatch,
    required this.horizontalPadding,
    required this.controlHeight,
    required this.minTapTarget,
    required this.topBarButtonSize,
    required this.cardRadius,
    required this.sectionGap,
    required this.cardSpacing,
  });

  factory AppLayoutMetrics.fromMediaQuery(MediaQueryData media) {
    final size = media.size;
    final shortestSide = size.shortestSide;
    final longestSide = size.longestSide;
    final isWatch = shortestSide <= 300 && longestSide <= 480;
    final horizontalPadding = isWatch
        ? math.min(12.0, math.max(8.0, shortestSide * 0.05))
        : 12.0;

    return AppLayoutMetrics(
      isWatch: isWatch,
      horizontalPadding: horizontalPadding,
      controlHeight: isWatch ? 64.0 : 48.0,
      minTapTarget: isWatch ? 60.0 : 48.0,
      topBarButtonSize: isWatch ? 56.0 : 48.0,
      cardRadius: isWatch ? 24.0 : 28.0,
      sectionGap: isWatch ? 14.0 : 28.0,
      cardSpacing: isWatch ? 6.0 : 8.0,
    );
  }

  static AppLayoutMetrics of(BuildContext context) {
    return AppLayoutMetrics.fromMediaQuery(MediaQuery.of(context));
  }

  static bool isWatchOf(BuildContext context) => of(context).isWatch;

  final bool isWatch;
  final double horizontalPadding;
  final double controlHeight;
  final double minTapTarget;
  final double topBarButtonSize;
  final double cardRadius;
  final double sectionGap;
  final double cardSpacing;
}
