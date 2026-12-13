import 'package:flutter/material.dart';

import 'app_palette.dart';

/// Type scale for Plus Jakarta Sans.
///
/// Headings: bold / extra bold with tight negative tracking (the brief asks for
/// -0.02em to -0.04em; values below are that ratio converted to logical pixels
/// for each size, e.g. 40px × -0.04 = -1.6).
/// Body: regular / medium with neutral or slightly loose tracking.
///
/// The styles here carry no colour on purpose. Read them through
/// `context.text` so the right light/dark colour is applied automatically.
class AppTextStyles {
  AppTextStyles._();

  static const display = TextStyle(
    fontSize: 40,
    height: 1.06,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.6, // -0.04em
  );

  static const h1 = TextStyle(
    fontSize: 30,
    height: 1.1,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.2, // -0.04em
  );

  static const h2 = TextStyle(
    fontSize: 22,
    height: 1.2,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.66, // -0.03em
  );

  static const h3 = TextStyle(
    fontSize: 17,
    height: 1.25,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.34, // -0.02em
  );

  /// Small uppercase eyebrow label above sections.
  static const eyebrow = TextStyle(
    fontSize: 11.5,
    height: 1.2,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.1,
  );

  static const body = TextStyle(
    fontSize: 15,
    height: 1.5,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.1,
  );

  static const bodyMedium = TextStyle(
    fontSize: 15,
    height: 1.5,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  static const bodyStrong = TextStyle(
    fontSize: 15,
    height: 1.4,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  static const caption = TextStyle(
    fontSize: 13,
    height: 1.4,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
  );

  static const captionSmall = TextStyle(
    fontSize: 11.5,
    height: 1.3,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
  );

  /// Big money figures — tabular figures keep columns from jittering.
  static const amount = TextStyle(
    fontSize: 34,
    height: 1.05,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.4,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const amountSmall = TextStyle(
    fontSize: 18,
    height: 1.2,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const amountNegative = TextStyle(
    fontSize: 15,
    height: 1.2,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}

/// The type scale resolved against the current [AppPalette].
class AppTextTheme {
  const AppTextTheme(this.palette);

  final AppPalette palette;

  TextStyle get display =>
      AppTextStyles.display.copyWith(color: palette.textPrimary);

  TextStyle get h1 => AppTextStyles.h1.copyWith(color: palette.textPrimary);

  TextStyle get h2 => AppTextStyles.h2.copyWith(color: palette.textPrimary);

  TextStyle get h3 => AppTextStyles.h3.copyWith(color: palette.textPrimary);

  TextStyle get eyebrow =>
      AppTextStyles.eyebrow.copyWith(color: palette.textSecondary);

  TextStyle get body => AppTextStyles.body.copyWith(color: palette.textPrimary);

  TextStyle get bodyMedium =>
      AppTextStyles.bodyMedium.copyWith(color: palette.textPrimary);

  TextStyle get bodyStrong =>
      AppTextStyles.bodyStrong.copyWith(color: palette.textPrimary);

  TextStyle get caption =>
      AppTextStyles.caption.copyWith(color: palette.textSecondary);

  TextStyle get captionSmall =>
      AppTextStyles.captionSmall.copyWith(color: palette.textSecondary);

  TextStyle get amount =>
      AppTextStyles.amount.copyWith(color: palette.textPrimary);

  TextStyle get amountSmall =>
      AppTextStyles.amountSmall.copyWith(color: palette.textPrimary);

  TextStyle get amountNegative =>
      AppTextStyles.amountNegative.copyWith(color: palette.danger);
}

/// `context.text.h1`, `context.text.caption`, …
extension AppTextThemeContext on BuildContext {
  AppTextTheme get text => AppTextTheme(palette);
}
