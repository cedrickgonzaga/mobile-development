import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_palette.dart';
import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';

/// The light/dark switch shown in the Home header.
///
/// A single tap swaps the theme and the icon/sun-moon cross-fades so the state
/// change is obvious. The tooltip and semantics label spell out what the next
/// tap will do, which keeps the button usable with a screen reader.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final label = isDark ? 'Switch to light mode' : 'Switch to dark mode';

    return Material(
      color: context.palette.surface,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: IconButton(
        onPressed: () {
          HapticFeedback.selectionClick();
          ThemeController.instance.toggle();
        },
        tooltip: label,
        icon: AnimatedSwitcher(
          duration: AppTheme.pressAnimation,
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: RotationTransition(
                turns: Tween<double>(begin: 0.7, end: 1).animate(animation),
                child: child,
              ),
            );
          },
          child: Icon(
            isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            key: ValueKey(isDark),
            size: 20,
          ),
        ),
      ),
    );
  }
}
