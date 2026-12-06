import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

/// The app's primary action button.
///
/// Mirrors `FloatingActionButton.extended` but animates its background colour
/// and scales down slightly while pressed, so it matches the rest of the
/// animated controls.
class AppFab extends StatefulWidget {
  const AppFab({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
  });

  final VoidCallback onPressed;
  final IconData icon;
  final String label;

  @override
  State<AppFab> createState() => _AppFabState();
}

class _AppFabState extends State<AppFab> {
  bool _pressed = false;
  bool _hovered = false;
  bool _focused = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  void _setHovered(bool value) {
    if (_hovered == value) return;
    setState(() => _hovered = value);
  }

  void _setFocused(bool value) {
    if (_focused == value) return;
    setState(() => _focused = value);
  }

  Color get _background {
    if (_pressed) return AppColors.purplePressed;
    if (_hovered || _focused) return AppColors.purpleHover;
    return AppColors.purple;
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(18);

    return AnimatedScale(
      scale: _pressed ? 0.96 : 1,
      duration: AppTheme.pressScaleAnimation,
      curve: Curves.easeOutCubic,
      child: Material(
        color: _background,
        animationDuration: AppTheme.pressAnimation,
        animateColor: true,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onPressed,
          onHighlightChanged: _setPressed,
          onHover: _setHovered,
          onFocusChange: _setFocused,
          splashColor: AppColors.purple16,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          focusColor: Colors.transparent,
          mouseCursor: SystemMouseCursors.click,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.icon, size: 24, color: AppColors.charcoal),
                const SizedBox(width: AppSpacing.sm),
                Text(widget.label, style: AppTextStyles.bodyStrong),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
