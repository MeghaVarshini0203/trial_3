import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/app.dart';
import 'package:cashora/services/onboarding_service.dart';

void main() {
  testWidgets(
    'Onboarding shows 3 screens, supports Next and Get Started, and persists completion',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      const service = OnboardingService();

      await tester.pumpWidget(
        const CashoraApp(showSplash: false, requireAuth: false),
      );
      await tester.pumpAndSettle();

      // Page 1: ATM Safety
      expect(find.text('ATM Safety Essentials'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      // Page 2: Fraud Prevention
      expect(find.text('Fraud Prevention'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      // Page 3: Customer Rights
      expect(find.text('Know Your Customer Rights'), findsOneWidget);
      expect(find.text('Skip'), findsNothing);
      expect(find.text('Get Started'), findsOneWidget);

      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      expect(find.text('Stay Safe at Every ATM'), findsOneWidget);
      expect(await service.isCompleted(), isTrue);
    },
  );

  testWidgets('Onboarding Skip completes onboarding and saves status', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    const service = OnboardingService();

    await tester.pumpWidget(
      const CashoraApp(showSplash: false, requireAuth: false),
    );
    await tester.pumpAndSettle();

    expect(find.text('ATM Safety Essentials'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Stay Safe at Every ATM'), findsOneWidget);
    expect(await service.isCompleted(), isTrue);
  });
}
