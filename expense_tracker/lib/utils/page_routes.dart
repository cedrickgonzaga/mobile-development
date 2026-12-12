import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// The app's screen-to-screen transition: a quick fade-through where the new
/// screen fades in while drifting up and scaling up very slightly.
///
/// Used for every push in the app — including "Add expense" from the Home and
/// Expenses tabs — so opening a screen never snaps into place. Kept as a
/// helper so screens stay readable: `Navigator.push(context,
/// fadeRoute(ExpenseFormScreen()))`.
Route<T> fadeRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: AppTheme.pageTransition,
    reverseTransitionDuration: AppTheme.pageTransitionReverse,
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final motion = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      // The fade starts a little after the movement so the incoming screen
      // doesn't appear as a flat overlay; it settles into place instead.
      final fade = CurvedAnimation(
        parent: animation,
        curve: const Interval(0.12, 1, curve: Curves.easeOut),
      );

      return FadeTransition(
        opacity: fade,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.045),
            end: Offset.zero,
          ).animate(motion),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.985, end: 1).animate(motion),
            child: child,
          ),
        ),
      );
    },
  );
}
