import 'package:expense_tracker/theme/app_theme.dart';
import 'package:expense_tracker/theme/theme_controller.dart';
import 'package:expense_tracker/widgets/theme_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Builds the same light/dark pair `main.dart` uses, with the toggle inside.
Widget _harness() {
  return ListenableBuilder(
    listenable: ThemeController.instance,
    builder: (context, _) {
      return MaterialApp(
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeController.instance.mode,
        home: const Scaffold(body: Center(child: ThemeToggleButton())),
      );
    },
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await ThemeController.instance.load();
  });

  testWidgets('the toggle flips between light and dark and remembers it', (
    tester,
  ) async {
    await tester.pumpWidget(_harness());
    await tester.pumpAndSettle();

    // System brightness is light in tests, so the button offers dark mode.
    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);

    await tester.tap(find.byType(ThemeToggleButton));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);
    expect(
      Theme.of(tester.element(find.byType(ThemeToggleButton))).brightness,
      Brightness.dark,
    );
    expect(
      (await SharedPreferences.getInstance()).getString('appearance_mode'),
      'dark',
    );

    await tester.tap(find.byType(ThemeToggleButton));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
    expect(
      Theme.of(tester.element(find.byType(ThemeToggleButton))).brightness,
      Brightness.light,
    );
  });
}
