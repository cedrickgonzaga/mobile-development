import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_palette.dart';
import 'app_text_styles.dart';

/// Material 3 theme built from the palette and type scale.
///
/// Both brightnesses share one builder, so every control keeps the same shape,
/// motion and spacing — only the semantic colours change.
class AppTheme {
  AppTheme._();

  static const fontFamily = 'PlusJakartaSans';

  /// Default corner radii used across cards, fields and sheets.
  static const cardRadius = 24.0;
  static const fieldRadius = 16.0;

  /// Shared rhythm for colour/scale transitions on every tappable control.
  static const pressAnimation = Duration(milliseconds: 180);
  static const pressScaleAnimation = Duration(milliseconds: 130);

  /// Shared rhythm for screen-to-screen transitions (tab switches and pushed
  /// routes). Long enough to read as motion, short enough to still feel snappy.
  static const pageTransition = Duration(milliseconds: 300);
  static const pageTransitionReverse = Duration(milliseconds: 240);

  /// How long the colour cross-fade between light and dark mode takes.
  static const themeTransition = Duration(milliseconds: 300);

  static ThemeData get light => _build(AppPalette.light, Brightness.light);

  static ThemeData get dark => _build(AppPalette.dark, Brightness.dark);

  static ThemeData _build(AppPalette palette, Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final scheme = ColorScheme(
      brightness: brightness,
      primary: palette.accent,
      onPrimary: palette.onAccent,
      primaryContainer: palette.accentSoft,
      onPrimaryContainer: palette.textPrimary,
      secondary: palette.positive,
      onSecondary: palette.onAccent,
      secondaryContainer: palette.positiveSoft,
      onSecondaryContainer: palette.textPrimary,
      tertiary: palette.warning,
      onTertiary: palette.onAccent,
      tertiaryContainer: palette.warningSoft,
      onTertiaryContainer: palette.textPrimary,
      error: palette.danger,
      onError: palette.onDanger,
      surface: palette.surface,
      onSurface: palette.textPrimary,
      onSurfaceVariant: palette.textSecondary,
      outline: palette.border,
      outlineVariant: palette.border,
      shadow: palette.shadow,
      scrim: Colors.black,
      inverseSurface: palette.snackbar,
      onInverseSurface: palette.onSnackbar,
      inversePrimary: palette.accent,
    );

    final textTheme = TextTheme(
      displayLarge: AppTextStyles.display.copyWith(color: palette.textPrimary),
      displayMedium: AppTextStyles.h1.copyWith(color: palette.textPrimary),
      displaySmall: AppTextStyles.h1.copyWith(color: palette.textPrimary),
      headlineLarge: AppTextStyles.h1.copyWith(color: palette.textPrimary),
      headlineMedium: AppTextStyles.h2.copyWith(color: palette.textPrimary),
      headlineSmall: AppTextStyles.h3.copyWith(color: palette.textPrimary),
      titleLarge: AppTextStyles.h3.copyWith(color: palette.textPrimary),
      titleMedium: AppTextStyles.bodyStrong.copyWith(
        color: palette.textPrimary,
      ),
      titleSmall: AppTextStyles.bodyMedium.copyWith(color: palette.textPrimary),
      bodyLarge: AppTextStyles.body.copyWith(color: palette.textPrimary),
      bodyMedium: AppTextStyles.bodyMedium.copyWith(color: palette.textPrimary),
      bodySmall: AppTextStyles.caption.copyWith(color: palette.textSecondary),
      labelLarge: AppTextStyles.bodyStrong.copyWith(color: palette.textPrimary),
      labelMedium: AppTextStyles.caption.copyWith(color: palette.textSecondary),
      labelSmall: AppTextStyles.captionSmall.copyWith(
        color: palette.textSecondary,
      ),
    ).apply(fontFamily: fontFamily);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: palette.background,
      textTheme: textTheme,
      visualDensity: VisualDensity.standard,
      extensions: <ThemeExtension<dynamic>>[palette],

      appBarTheme: AppBarTheme(
        backgroundColor: palette.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.h2.copyWith(color: palette.textPrimary),
        iconTheme: IconThemeData(color: palette.textPrimary, size: 22),
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),

      cardTheme: CardThemeData(
        color: palette.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          animationDuration: pressAnimation,
          backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
          backgroundBuilder: _animatedBackground(
            base: palette.buttonBase,
            pressed: palette.buttonPressedBase,
            hovered: palette.buttonHoverBase,
            focused: palette.buttonHoverBase,
            disabled: palette.disabledFill,
          ),
          foregroundColor: _animatedColor(
            base: palette.buttonForeground,
            pressed: palette.buttonPressedForeground,
            hovered: palette.buttonForeground,
            focused: palette.buttonForeground,
            disabled: palette.disabledOnAccent,
          ),
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          elevation: const WidgetStatePropertyAll(0),
          minimumSize: const WidgetStatePropertyAll(Size(0, 56)),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(
              fontFamily: fontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.1,
            ),
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          animationDuration: pressAnimation,
          foregroundColor: _animatedColor(
            base: palette.textPrimary,
            pressed: palette.textPrimary,
            hovered: palette.textPrimary,
            focused: palette.textPrimary,
            disabled: palette.disabled,
          ),
          backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
          backgroundBuilder: _animatedBackground(
            base: Colors.transparent,
            pressed: palette.accentSoft,
            hovered: palette.accentFaint,
            focused: palette.accentFaint,
            disabled: Colors.transparent,
          ),
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          minimumSize: const WidgetStatePropertyAll(Size(0, 52)),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          ),
          side: _animatedSide(
            base: BorderSide(color: palette.border),
            pressed: BorderSide(color: palette.accent, width: 1.2),
            focused: BorderSide(color: palette.accent, width: 1.2),
            disabled: BorderSide(color: palette.borderFaint),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(
              fontFamily: fontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.1,
            ),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          animationDuration: pressAnimation,
          foregroundColor: _animatedColor(
            base: palette.textPrimary,
            pressed: palette.textPrimary,
            hovered: palette.textPrimary,
            focused: palette.textPrimary,
            disabled: palette.disabled,
          ),
          backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
          backgroundBuilder: _animatedBackground(
            base: Colors.transparent,
            pressed: palette.accentFaint,
            hovered: palette.borderFaint,
            focused: palette.borderFaint,
            disabled: Colors.transparent,
          ),
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(
              fontFamily: fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.1,
            ),
          ),
        ),
      ),

      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          animationDuration: pressAnimation,
          foregroundColor: _animatedColor(
            base: palette.textPrimary,
            pressed: palette.textPrimary,
            hovered: palette.textPrimary,
            focused: palette.textPrimary,
            disabled: palette.disabled,
          ),
          backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
          backgroundBuilder: _animatedBackground(
            base: Colors.transparent,
            pressed: palette.accentSoft,
            hovered: palette.accentFaint,
            focused: palette.accentFaint,
            disabled: Colors.transparent,
          ),
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.inputFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        hintStyle: AppTextStyles.body.copyWith(color: palette.textSecondary),
        labelStyle: AppTextStyles.caption.copyWith(
          color: palette.textSecondary,
        ),
        floatingLabelStyle: AppTextStyles.captionSmall.copyWith(
          color: palette.textSecondary,
        ),
        errorStyle: AppTextStyles.captionSmall.copyWith(
          color: palette.danger,
          fontWeight: FontWeight.w500,
        ),
        helperStyle: AppTextStyles.captionSmall.copyWith(
          color: palette.textSecondary,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(fieldRadius),
          borderSide: BorderSide(color: palette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(fieldRadius),
          borderSide: BorderSide(color: palette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(fieldRadius),
          borderSide: BorderSide(color: palette.accent, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(fieldRadius),
          borderSide: BorderSide(color: palette.danger, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(fieldRadius),
          borderSide: BorderSide(color: palette.danger, width: 1.6),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(fieldRadius),
          borderSide: BorderSide(color: palette.borderFaint),
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: palette.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: palette.accentSoft,
        elevation: 0,
        height: 70,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: selected ? palette.textPrimary : palette.textSecondary,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return AppTextStyles.captionSmall.copyWith(
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? palette.textPrimary : palette.textSecondary,
            letterSpacing: 0.2,
          );
        }),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: palette.accent,
        foregroundColor: palette.onAccent,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: palette.snackbar,
        contentTextStyle: AppTextStyles.body.copyWith(
          color: palette.onSnackbar,
        ),
        actionTextColor: palette.warning,
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        insetPadding: const EdgeInsets.fromLTRB(20, 0, 20, 88),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: palette.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: AppTextStyles.h2.copyWith(color: palette.textPrimary),
        contentTextStyle: AppTextStyles.body.copyWith(
          color: palette.textSecondary,
        ),
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: palette.border,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: palette.surface,
        selectedColor: palette.accentSoft,
        disabledColor: palette.borderFaint,
        side: BorderSide(color: palette.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        labelStyle: AppTextStyles.caption.copyWith(
          fontWeight: FontWeight.w600,
          color: palette.textPrimary,
        ),
        secondaryLabelStyle: AppTextStyles.caption.copyWith(
          fontWeight: FontWeight.w700,
          color: palette.textPrimary,
        ),
        showCheckmark: false,
        elevation: 0,
        pressElevation: 0,
      ),

      dividerTheme: DividerThemeData(
        color: palette.border,
        thickness: 1,
        space: 1,
      ),

      listTileTheme: ListTileThemeData(
        iconColor: palette.textPrimary,
        textColor: palette.textPrimary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: palette.accent,
        linearTrackColor: palette.border,
        circularTrackColor: palette.border,
      ),

      datePickerTheme: DatePickerThemeData(
        backgroundColor: palette.surface,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: palette.accentSoft,
        headerForegroundColor: palette.textPrimary,
        dividerColor: palette.border,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        weekdayStyle: AppTextStyles.captionSmall.copyWith(
          color: palette.textSecondary,
          fontWeight: FontWeight.w700,
        ),
        dayStyle: AppTextStyles.bodyMedium.copyWith(color: palette.textPrimary),
        todayForegroundColor: WidgetStatePropertyAll(palette.textPrimary),
        todayBorder: BorderSide(color: palette.accent),
        yearStyle: AppTextStyles.caption.copyWith(color: palette.textSecondary),
      ),

      textSelectionTheme: TextSelectionThemeData(
        cursorColor: palette.accent,
        selectionColor: palette.accentSoft,
        selectionHandleColor: palette.accent,
      ),

      splashColor: palette.splash,
      highlightColor: Colors.transparent,
    );
  }

  /// Destructive filled button with the same press animation as the main
  /// `FilledButton` theme, just in the danger colour.
  static ButtonStyle dangerFilledButtonStyle(AppPalette palette) {
    return ButtonStyle(
      animationDuration: pressAnimation,
      backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
      backgroundBuilder: _animatedBackground(
        base: palette.danger,
        pressed: palette.dangerPressed,
        hovered: palette.dangerPressed,
        focused: palette.dangerPressed,
        disabled: palette.danger.withValues(alpha: 0.45),
      ),
      foregroundColor: _animatedColor(
        base: palette.onDanger,
        pressed: palette.onDanger,
        hovered: palette.onDanger,
        focused: palette.onDanger,
        disabled: palette.onDanger.withValues(alpha: 0.7),
      ),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
    );
  }

  /// Destructive outlined button with a soft danger wash on press.
  static ButtonStyle dangerOutlinedButtonStyle(AppPalette palette) {
    return ButtonStyle(
      animationDuration: pressAnimation,
      foregroundColor: _animatedColor(
        base: palette.danger,
        pressed: palette.danger,
        hovered: palette.danger,
        focused: palette.danger,
        disabled: palette.disabled,
      ),
      backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
      backgroundBuilder: _animatedBackground(
        base: Colors.transparent,
        pressed: palette.dangerSoft,
        hovered: palette.dangerFaint,
        focused: palette.dangerFaint,
        disabled: Colors.transparent,
      ),
      side: _animatedSide(
        base: BorderSide(color: palette.danger.withValues(alpha: 0.35)),
        pressed: BorderSide(color: palette.danger, width: 1.2),
        focused: BorderSide(color: palette.danger, width: 1.2),
        disabled: BorderSide(color: palette.danger.withValues(alpha: 0.15)),
      ),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
    );
  }
}

/// Resolves a colour for each Material state, so background and foreground
/// colours animate smoothly instead of switching instantly.
Color _resolveColor(
  Set<WidgetState> states, {
  required Color base,
  Color? pressed,
  Color? hovered,
  Color? focused,
  Color? disabled,
}) {
  if (states.contains(WidgetState.disabled)) return disabled ?? base;
  if (states.contains(WidgetState.pressed)) return pressed ?? base;
  if (states.contains(WidgetState.focused)) {
    return focused ?? hovered ?? base;
  }
  if (states.contains(WidgetState.hovered)) return hovered ?? base;
  return base;
}

/// A [WidgetStateProperty] wrapper around [_resolveColor].
WidgetStateProperty<Color?> _animatedColor({
  required Color base,
  Color? pressed,
  Color? hovered,
  Color? focused,
  Color? disabled,
}) {
  return WidgetStateProperty.resolveWith<Color?>(
    (states) => _resolveColor(
      states,
      base: base,
      pressed: pressed,
      hovered: hovered,
      focused: focused,
      disabled: disabled,
    ),
  );
}

/// Builds the button background with an implicit colour animation.
///
/// `ButtonStyle.animationDuration` only animates elevation, shape and text;
/// this layer is what makes the background colour fade between states.
ButtonLayerBuilder _animatedBackground({
  required Color base,
  Color? pressed,
  Color? hovered,
  Color? focused,
  Color? disabled,
}) {
  return (context, states, child) {
    return AnimatedContainer(
      duration: AppTheme.pressAnimation,
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: _resolveColor(
          states,
          base: base,
          pressed: pressed,
          hovered: hovered,
          focused: focused,
          disabled: disabled,
        ),
      ),
      child: child,
    );
  };
}

/// Border-side counterpart of [_animatedColor].
WidgetStateProperty<BorderSide?> _animatedSide({
  required BorderSide base,
  BorderSide? pressed,
  BorderSide? focused,
  BorderSide? disabled,
}) {
  return WidgetStateProperty.resolveWith<BorderSide?>((states) {
    if (states.contains(WidgetState.disabled)) return disabled ?? base;
    if (states.contains(WidgetState.pressed)) return pressed ?? base;
    if (states.contains(WidgetState.focused)) return focused ?? base;
    return base;
  });
}
