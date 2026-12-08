import 'package:material_ui/material_ui.dart';

@immutable
class AppMotion extends ThemeExtension<AppMotion> {
  const AppMotion({required this.quick, this.reduced = false});

  final bool quick;
  final bool reduced;

  bool get usesExpressiveMotion => !quick && !reduced;

  Duration get fast => reduced
      ? Duration.zero
      : quick
      ? Durations.short2
      : Durations.short4;

  Duration get standard => reduced
      ? Duration.zero
      : quick
      ? Durations.short3
      : Durations.medium2;

  Duration get emphasized => reduced
      ? Duration.zero
      : quick
      ? Durations.short4
      : Durations.medium4;

  Duration get celebration => reduced
      ? Duration.zero
      : quick
      ? const Duration(milliseconds: 220)
      : const Duration(milliseconds: 920);

  Duration staggerDelay(int index) {
    if (reduced) return Duration.zero;
    final step = quick ? 8 : 24;
    final cap = quick ? 40 : 160;
    return Duration(milliseconds: (index * step).clamp(0, cap));
  }

  Curve get enterCurve => reduced ? Curves.linear : Easing.emphasizedDecelerate;

  Curve get exitCurve => reduced ? Curves.linear : Easing.emphasizedAccelerate;

  static AppMotion of(BuildContext context) {
    final extension =
        Theme.of(context).extension<AppMotion>() ??
        const AppMotion(quick: false);
    final reduced = MediaQuery.disableAnimationsOf(context);
    return extension.copyWith(reduced: reduced);
  }

  @override
  AppMotion copyWith({bool? quick, bool? reduced}) {
    return AppMotion(
      quick: quick ?? this.quick,
      reduced: reduced ?? this.reduced,
    );
  }

  @override
  AppMotion lerp(covariant AppMotion? other, double t) {
    if (other == null) return this;
    return t < 0.5 ? this : other;
  }
}
