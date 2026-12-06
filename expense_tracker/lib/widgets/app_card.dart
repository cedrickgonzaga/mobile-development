import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';

/// The white, 24px-radius card used by every screen.
///
/// Keeping the shadow and radius here means a design tweak is a one-line
/// change instead of a find-and-replace across the app.
///
/// When [onTap] is provided the card also gets a smooth colour wash and a
/// subtle scale-down on press.
class AppCard extends StatefulWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.onTap,
    this.color,
    this.shadow = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final bool shadow;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppTheme.cardRadius);
    final baseColor = widget.color ?? AppColors.white;
    final cardColor = _pressed
        ? Color.alphaBlend(AppColors.purple10, baseColor)
        : baseColor;

    final card = Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: widget.shadow ? AppSpacing.cardShadow : null,
      ),
      child: Material(
        color: cardColor,
        animationDuration: AppTheme.pressAnimation,
        animateColor: true,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHighlightChanged: widget.onTap == null ? null : _setPressed,
          splashColor: AppColors.purple16,
          highlightColor: Colors.transparent,
          hoverColor: AppColors.purple10,
          focusColor: AppColors.purple10,
          child: Padding(padding: widget.padding, child: widget.child),
        ),
      ),
    );

    if (widget.onTap == null) return card;

    return AnimatedScale(
      scale: _pressed ? 0.985 : 1,
      duration: AppTheme.pressScaleAnimation,
      curve: Curves.easeOutCubic,
      child: card,
    );
  }
}
