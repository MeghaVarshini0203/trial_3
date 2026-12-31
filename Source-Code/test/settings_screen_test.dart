import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/providers/cashora_progress_controller.dart';
import 'package:cashora/screens/settings_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  testWidgets(
    'SettingsScreen shows stats, theme & text-size controls, notification toggles, and reset confirmation',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final controller = CashoraProgressController();
      addTearDown(controller.dispose);

      controller.markModuleExplored('fundamentals');
      controller.updateQuizState({0: 1, 1: 0, 2: 1}, 3);

      var activeTheme = ThemeMode.system;
      var activeScale = 1.0;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: StatefulBuilder(
            builder: (context, setState) {
              return SettingsScreen(
                progress: controller,
                themeMode: activeTheme,
                onChangeThemeMode: (m) => setState(() => activeTheme = m),
                textScale: activeScale,
                onChangeTextScale: (s) => setState(() => activeScale = s),
              );
            },
          ),
        ),
      );

      expect(find.text('Profile & Settings'), findsOneWidget);
      expect(find.text('Lessons: 1/7'), findsOneWidget);
      expect(find.text('Quiz Score: 3/107'), findsOneWidget);

      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();
      expect(activeTheme, ThemeMode.dark);

      await tester.scrollUntilVisible(
        find.text('Large'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Large'));
      await tester.pumpAndSettle();
      expect(activeScale, 1.15);

      await tester.scrollUntilVisible(
        find.text('Learning Reminders'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Learning Reminders'));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Reset Learning Progress'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Reset Learning Progress'));
      await tester.pumpAndSettle();

      expect(find.text('Reset Learning Progress?'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Reset'));
      await tester.pumpAndSettle();

      expect(controller.exploredModulesCount, 0);
      expect(controller.quizScore, 0);
    },
  );
}
