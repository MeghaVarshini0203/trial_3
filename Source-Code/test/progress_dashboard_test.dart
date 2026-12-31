import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/models/bookmark_item.dart';
import 'package:cashora/providers/cashora_progress_controller.dart';
import 'package:cashora/screens/progress_dashboard_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  testWidgets(
    'ProgressDashboardScreen displays statistics, overall percentage, and unlocked achievements',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final controller = CashoraProgressController();
      addTearDown(controller.dispose);

      controller.markModuleExplored('fundamentals');
      controller.toggleChecklistItem(0, true);
      controller.updateQuizState({0: 1, 1: 0, 2: 1}, 3);
      await controller.toggleBookmark(
        const BookmarkItem(
          id: 'tip_0',
          type: BookmarkType.safetyTip,
          title: 'Tug the Card Reader Bezel',
          subtitle: 'Hardware Check',
          detail: 'Always tug gently.',
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: ProgressDashboardScreen(progress: controller),
        ),
      );

      expect(find.text('Overall Readiness'), findsOneWidget);
      expect(find.text('Achievements unlocked: 3 / 5'), findsOneWidget);
      expect(find.text('Completed Lessons'), findsOneWidget);
      expect(find.text('1 / 7'), findsOneWidget);
      expect(find.text('3 / 107 (100%)'), findsOneWidget);
      expect(find.text('1 saved'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Safety Starter'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Safety Starter'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Fraud Defender'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Fraud Defender'), findsOneWidget);
    },
  );
}
