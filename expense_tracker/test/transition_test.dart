import 'package:expense_tracker/screens/expense_list_screen.dart';
import 'package:expense_tracker/screens/home_screen.dart';
import 'package:expense_tracker/screens/main_shell.dart';
import 'package:expense_tracker/theme/app_theme.dart';
import 'package:expense_tracker/utils/page_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('switching tabs cross-fades instead of snapping', (tester) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const MainShell()),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.tap(find.text('Expenses'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // Mid-transition both tabs are on stage and the incoming one is partially
    // faded in — proof that the switch is animated rather than instant.
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(ExpenseListScreen), findsOneWidget);

    final fade = tester.widget<FadeTransition>(
      find
          .ancestor(
            of: find.byType(ExpenseListScreen),
            matching: find.byType(FadeTransition),
          )
          .first,
    );
    expect(fade.opacity.value, greaterThan(0.0));
    expect(fade.opacity.value, lessThan(1.0));

    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(HomeScreen), findsNothing);
    expect(find.byType(ExpenseListScreen), findsOneWidget);
  });

  testWidgets('pushing a screen fades and slides it in', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).push<void>(
                  fadeRoute(
                    const Scaffold(body: Center(child: Text('Form screen'))),
                  ),
                ),
                child: const Text('Add expense'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Add expense'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Form screen'), findsOneWidget);

    final fades = tester.widgetList<FadeTransition>(
      find.byType(FadeTransition),
    );
    expect(
      fades.any((fade) => fade.opacity.value > 0 && fade.opacity.value < 1),
      isTrue,
      reason: 'the incoming screen should be partially faded in mid-push',
    );

    await tester.pump(const Duration(milliseconds: 400));
    final settled = tester.widgetList<FadeTransition>(
      find.byType(FadeTransition),
    );
    expect(settled.every((fade) => fade.opacity.value == 1), isTrue);
  });
}
