import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/models/gamification_state.dart';
import 'package:cashora/providers/cashora_progress_controller.dart';
import 'package:cashora/screens/gamification_screen.dart';
import 'package:cashora/services/gamification_service.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test(
    'GamificationService awards points, tracks streaks, computes levels, and prevents duplicate rewards',
    () async {
      const service = GamificationService();

      final firstClaim = await service.claimReward(
        rewardId: 'chal_first_lesson',
        points: 50,
      );
      final duplicateClaim = await service.claimReward(
        rewardId: 'chal_first_lesson',
        points: 50,
      );

      expect(firstClaim, isTrue);
      expect(duplicateClaim, isFalse);

      final day1 = await service.recordDailyActivity(DateTime(2026, 12, 30));
      final day2 = await service.recordDailyActivity(DateTime(2026, 12, 31));
      expect(day1, 1);
      expect(day2, 2);

      final state = await service.load();
      expect(state.points, 50);
      expect(GamificationLevel.forPoints(state.points).level, 2);
      expect(GamificationLevel.forPoints(state.points).title, 'Vigilant User');
    },
  );

  testWidgets(
    'GamificationScreen allows claiming eligible challenge once and prevents duplicate claims',
    (tester) async {
      final controller = CashoraProgressController();
      addTearDown(controller.dispose);
      controller.markModuleExplored('fundamentals');

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: GamificationScreen(progress: controller),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Rewards & Challenges'), findsOneWidget);
      expect(find.text('Level 1 • ATM Novice'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Claim'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Claim'));
      await tester.pumpAndSettle();

      expect(find.text('Claimed'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('50 XP'),
        -200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('50 XP'), findsOneWidget);
      expect(find.text('Level 2 • Vigilant User'), findsOneWidget);
    },
  );
}
