import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Semantic colours for one brightness.
///
/// Widgets read this through `context.palette` instead of the raw [AppColors]
/// constants, so the exact same widget tree works in light and dark mode.
/// It lives on [ThemeData] as a [ThemeExtension], which means switching themes
/// also animates the colours instead of swapping them instantly.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.inputFill,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.borderFaint,
    required this.accent,
    required this.accentSoft,
    required this.accentFaint,
    required this.accentHover,
    required this.accentPressed,
    required this.onAccent,
    required this.positive,
    required this.positiveSoft,
    required this.warning,
    required this.warningSoft,
    required this.danger,
    required this.dangerSoft,
    required this.dangerFaint,
    required this.dangerPressed,
    required this.onDanger,
    required this.buttonBase,
    required this.buttonForeground,
    required this.buttonPressedBase,
    required this.buttonPressedForeground,
    required this.buttonHoverBase,
    required this.snackbar,
    required this.onSnackbar,
    required this.shadow,
    required this.splash,
    required this.disabled,
    required this.disabledFill,
    required this.disabledOnAccent,
  });

  final Color background;
  final Color surface;
  final Color surfaceMuted;
  final Color inputFill;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;
  final Color borderFaint;
  final Color accent;
  final Color accentSoft;
  final Color accentFaint;
  final Color accentHover;
  final Color accentPressed;
  final Color onAccent;
  final Color positive;
  final Color positiveSoft;
  final Color warning;
  final Color warningSoft;
  final Color danger;
  final Color dangerSoft;
  final Color dangerFaint;
  final Color dangerPressed;
  final Color onDanger;
  final Color buttonBase;
  final Color buttonForeground;
  final Color buttonPressedBase;
  final Color buttonPressedForeground;
  final Color buttonHoverBase;
  final Color snackbar;
  final Color onSnackbar;
  final Color shadow;
  final Color splash;
  final Color disabled;
  final Color disabledFill;
  final Color disabledOnAccent;

  /// The original palette, unchanged.
  static const light = AppPalette(
    background: AppColors.sage,
    surface: AppColors.white,
    surfaceMuted: AppColors.sage,
    inputFill: AppColors.white,
    textPrimary: AppColors.charcoal,
    textSecondary: AppColors.muted,
    border: AppColors.charcoal08,
    borderFaint: AppColors.charcoal04,
    accent: AppColors.purple,
    accentSoft: AppColors.purple16,
    accentFaint: AppColors.purple10,
    accentHover: AppColors.purpleHover,
    accentPressed: AppColors.purplePressed,
    onAccent: AppColors.charcoal,
    positive: AppColors.teal,
    positiveSoft: AppColors.teal16,
    warning: AppColors.yellow,
    warningSoft: AppColors.yellow24,
    danger: AppColors.danger,
    dangerSoft: AppColors.danger16,
    dangerFaint: AppColors.danger10,
    dangerPressed: AppColors.dangerPressed,
    onDanger: AppColors.white,
    buttonBase: AppColors.charcoal,
    buttonForeground: AppColors.white,
    buttonPressedBase: AppColors.purple,
    buttonPressedForeground: AppColors.charcoal,
    buttonHoverBase: AppColors.charcoalPressed,
    snackbar: AppColors.charcoal,
    onSnackbar: AppColors.white,
    shadow: Color(0x0F282A2E),
    splash: AppColors.charcoal04,
    disabled: AppColors.charcoal45,
    disabledFill: AppColors.charcoal45,
    disabledOnAccent: AppColors.white70,
  );

  /// Night palette: same brand hues, lifted for contrast on deep surfaces.
  static const dark = AppPalette(
    background: AppColors.darkBackground,
    surface: AppColors.darkSurface,
    surfaceMuted: AppColors.darkSurfaceMuted,
    inputFill: AppColors.darkInputFill,
    textPrimary: AppColors.darkText,
    textSecondary: AppColors.darkMuted,
    border: AppColors.darkBorder,
    borderFaint: AppColors.darkBorderFaint,
    accent: AppColors.darkPurple,
    accentSoft: AppColors.darkPurple16,
    accentFaint: AppColors.darkPurple10,
    accentHover: AppColors.darkPurpleHover,
    accentPressed: AppColors.darkPurplePressed,
    onAccent: AppColors.darkOnAccent,
    positive: AppColors.darkTeal,
    positiveSoft: AppColors.darkTeal16,
    warning: AppColors.darkYellow,
    warningSoft: AppColors.darkYellow24,
    danger: AppColors.darkDanger,
    dangerSoft: AppColors.darkDanger16,
    dangerFaint: AppColors.darkDanger10,
    dangerPressed: AppColors.darkDangerPressed,
    onDanger: AppColors.darkOnAccent,
    buttonBase: AppColors.darkPurple,
    buttonForeground: AppColors.darkOnAccent,
    buttonPressedBase: AppColors.darkPurplePressed,
    buttonPressedForeground: AppColors.darkOnAccent,
    buttonHoverBase: AppColors.darkPurpleHover,
    snackbar: AppColors.darkSnackbar,
    onSnackbar: AppColors.darkText,
    shadow: AppColors.darkShadow,
    splash: AppColors.darkWash,
    disabled: AppColors.darkDisabled,
    disabledFill: AppColors.darkDisabledFill,
    disabledOnAccent: AppColors.darkDisabledOnAccent,
  );

  /// Rounded-card shadow used by every screen.
  List<BoxShadow> get cardShadow => [
    BoxShadow(color: shadow, blurRadius: 24, offset: const Offset(0, 8)),
  ];

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceMuted,
    Color? inputFill,
    Color? textPrimary,
    Color? textSecondary,
    Color? border,
    Color? borderFaint,
    Color? accent,
    Color? accentSoft,
    Color? accentFaint,
    Color? accentHover,
    Color? accentPressed,
    Color? onAccent,
    Color? positive,
    Color? positiveSoft,
    Color? warning,
    Color? warningSoft,
    Color? danger,
    Color? dangerSoft,
    Color? dangerFaint,
    Color? dangerPressed,
    Color? onDanger,
    Color? buttonBase,
    Color? buttonForeground,
    Color? buttonPressedBase,
    Color? buttonPressedForeground,
    Color? buttonHoverBase,
    Color? snackbar,
    Color? onSnackbar,
    Color? shadow,
    Color? splash,
    Color? disabled,
    Color? disabledFill,
    Color? disabledOnAccent,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      inputFill: inputFill ?? this.inputFill,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      borderFaint: borderFaint ?? this.borderFaint,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      accentFaint: accentFaint ?? this.accentFaint,
      accentHover: accentHover ?? this.accentHover,
      accentPressed: accentPressed ?? this.accentPressed,
      onAccent: onAccent ?? this.onAccent,
      positive: positive ?? this.positive,
      positiveSoft: positiveSoft ?? this.positiveSoft,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      dangerFaint: dangerFaint ?? this.dangerFaint,
      dangerPressed: dangerPressed ?? this.dangerPressed,
      onDanger: onDanger ?? this.onDanger,
      buttonBase: buttonBase ?? this.buttonBase,
      buttonForeground: buttonForeground ?? this.buttonForeground,
      buttonPressedBase: buttonPressedBase ?? this.buttonPressedBase,
      buttonPressedForeground:
          buttonPressedForeground ?? this.buttonPressedForeground,
      buttonHoverBase: buttonHoverBase ?? this.buttonHoverBase,
      snackbar: snackbar ?? this.snackbar,
      onSnackbar: onSnackbar ?? this.onSnackbar,
      shadow: shadow ?? this.shadow,
      splash: splash ?? this.splash,
      disabled: disabled ?? this.disabled,
      disabledFill: disabledFill ?? this.disabledFill,
      disabledOnAccent: disabledOnAccent ?? this.disabledOnAccent,
    );
  }

  @override
  AppPalette lerp(covariant AppPalette? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      surfaceMuted: mix(surfaceMuted, other.surfaceMuted),
      inputFill: mix(inputFill, other.inputFill),
      textPrimary: mix(textPrimary, other.textPrimary),
      textSecondary: mix(textSecondary, other.textSecondary),
      border: mix(border, other.border),
      borderFaint: mix(borderFaint, other.borderFaint),
      accent: mix(accent, other.accent),
      accentSoft: mix(accentSoft, other.accentSoft),
      accentFaint: mix(accentFaint, other.accentFaint),
      accentHover: mix(accentHover, other.accentHover),
      accentPressed: mix(accentPressed, other.accentPressed),
      onAccent: mix(onAccent, other.onAccent),
      positive: mix(positive, other.positive),
      positiveSoft: mix(positiveSoft, other.positiveSoft),
      warning: mix(warning, other.warning),
      warningSoft: mix(warningSoft, other.warningSoft),
      danger: mix(danger, other.danger),
      dangerSoft: mix(dangerSoft, other.dangerSoft),
      dangerFaint: mix(dangerFaint, other.dangerFaint),
      dangerPressed: mix(dangerPressed, other.dangerPressed),
      onDanger: mix(onDanger, other.onDanger),
      buttonBase: mix(buttonBase, other.buttonBase),
      buttonForeground: mix(buttonForeground, other.buttonForeground),
      buttonPressedBase: mix(buttonPressedBase, other.buttonPressedBase),
      buttonPressedForeground: mix(
        buttonPressedForeground,
        other.buttonPressedForeground,
      ),
      buttonHoverBase: mix(buttonHoverBase, other.buttonHoverBase),
      snackbar: mix(snackbar, other.snackbar),
      onSnackbar: mix(onSnackbar, other.onSnackbar),
      shadow: mix(shadow, other.shadow),
      splash: mix(splash, other.splash),
      disabled: mix(disabled, other.disabled),
      disabledFill: mix(disabledFill, other.disabledFill),
      disabledOnAccent: mix(disabledOnAccent, other.disabledOnAccent),
    );
  }
}

/// `context.palette` is the only way widgets read colours.
extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
