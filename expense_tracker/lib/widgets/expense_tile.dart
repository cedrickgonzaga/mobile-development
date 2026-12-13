import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import 'category_badge.dart';

/// One expense row: tinted category icon, title + meta, amount on the right.
/// The surrounding white card is supplied by the parent.
class ExpenseTile extends StatefulWidget {
  const ExpenseTile({
    super.key,
    required this.expense,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(vertical: 12),
  });

  final Expense expense;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  State<ExpenseTile> createState() => _ExpenseTileState();
}

class _ExpenseTileState extends State<ExpenseTile> {
  bool _pressed = false;
  final _radius = BorderRadius.circular(14);

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final expense = widget.expense;
    final palette = context.palette;

    return AnimatedContainer(
      duration: AppTheme.pressAnimation,
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: _pressed ? palette.accentFaint : Colors.transparent,
        borderRadius: _radius,
      ),
      child: InkWell(
        onTap: widget.onTap,
        onHighlightChanged: widget.onTap == null ? null : _setPressed,
        borderRadius: _radius,
        splashColor: palette.accentSoft,
        highlightColor: Colors.transparent,
        hoverColor: palette.accentFaint,
        focusColor: palette.accentFaint,
        child: Padding(
          padding: widget.padding,
          child: Row(
            children: [
              CategoryBadge(category: expense.category),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      expense.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodyStrong,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${expense.category.label} · '
                      '${Formatters.date(expense.date)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                Formatters.peso(expense.amount),
                style: context.text.amountSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
