import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'about_screen.dart';
import 'expense_list_screen.dart';
import 'home_screen.dart';

/// Holds the three top-level tabs.
///
/// The body is built from a switch inside an AnimatedSwitcher (rather than an
/// IndexedStack) so switching tabs recreates the screen and re-reads its data
/// from SQLite. The switcher cross-fades the outgoing tab into the incoming one
/// while the new tab drifts up and settles into place, replacing the old
/// instant swap with a smooth transition.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _selectTab(int index) {
    if (index == _index) return;
    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: AppTheme.pageTransition,
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        layoutBuilder: (currentChild, previousChildren) {
          return Stack(
            fit: StackFit.expand,
            children: [
              ...previousChildren,
              ?currentChild,
            ],
          );
        },
        transitionBuilder: (child, animation) {
          final motion = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
            reverseCurve: Curves.easeInCubic,
          );
          // Staggered fade: the outgoing tab stays visible for the first
          // moment, then both tabs cross-fade so the switch never flashes.
          final fade = CurvedAnimation(
            parent: animation,
            curve: const Interval(0.12, 1, curve: Curves.easeOut),
          );

          return FadeTransition(
            opacity: fade,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.025),
                end: Offset.zero,
              ).animate(motion),
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.985, end: 1).animate(motion),
                child: child,
              ),
            ),
          );
        },
        child: switch (_index) {
          0 => HomeScreen(
            key: const ValueKey('home'),
            onViewAll: () => _selectTab(1),
          ),
          1 => const ExpenseListScreen(key: ValueKey('expenses')),
          _ => const AboutScreen(key: ValueKey('about')),
        },
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.charcoal08,
              blurRadius: 20,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _selectTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.space_dashboard_outlined),
              selectedIcon: Icon(Icons.space_dashboard_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long_rounded),
              label: 'Expenses',
            ),
            NavigationDestination(
              icon: Icon(Icons.info_outline_rounded),
              selectedIcon: Icon(Icons.info_rounded),
              label: 'About',
            ),
          ],
        ),
      ),
    );
  }
}
