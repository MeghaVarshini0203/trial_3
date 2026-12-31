import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/app.dart';
import 'package:cashora/models/learning_stage.dart';
import 'package:cashora/services/learning_guide_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'cashora_onboarding_completed': true,
    });
  });

  testWidgets(
    'LearningGuideScreen navigates Before/During/After with Previous/Next and saves completion',
    (tester) async {
      const service = LearningGuideService();

      await tester.pumpWidget(
        const CashoraApp(showSplash: false, requireAuth: false),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Illustrated Guide'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('Illustrated Guide'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Illustrated Guide'));
      await tester.pumpAndSettle();

      expect(LearningStage.stages.length, 3);
      expect(find.text('In Progress'), findsOneWidget);
      expect(find.text('1 / 3'), findsOneWidget);
      expect(find.text('Before You Approach the ATM'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      expect(find.text('2 / 3'), findsOneWidget);
      expect(find.text('While Using the ATM'), findsOneWidget);

      await tester.tap(find.text('Previous'));
      await tester.pumpAndSettle();

      expect(find.text('1 / 3'), findsOneWidget);
      expect(find.text('Before You Approach the ATM'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      expect(find.text('3 / 3'), findsOneWidget);
      expect(find.text('After Completing Your Transaction'), findsOneWidget);
      expect(find.text('Complete Guide'), findsOneWidget);

      await tester.tap(find.text('Complete Guide'));
      await tester.pumpAndSettle();

      expect(find.text('Completed'), findsOneWidget);
      expect(await service.isCompleted(), isTrue);
    },
  );
}
