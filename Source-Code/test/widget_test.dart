import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'cashora_onboarding_completed': true,
    });
  });

  testWidgets('Cashora app shell renders navigation and switches tabs', (
    tester,
  ) async {
    await tester.pumpWidget(
      const CashoraApp(showSplash: false, requireAuth: false),
    );
    await tester.pumpAndSettle();

    expect(find.text('Cashora'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Modules'), findsOneWidget);
    expect(find.text('Checklist'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);

    await tester.tap(find.text('Modules'));
    await tester.pumpAndSettle();
    expect(find.text('Safety Modules'), findsWidgets);

    await tester.tap(find.text('Checklist'));
    await tester.pumpAndSettle();
    expect(find.text('ATM Safety Checklist'), findsOneWidget);

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('ATM Safety Quiz'), findsOneWidget);
  });

  testWidgets('Cashora theme toggle switches light and dark mode', (
    tester,
  ) async {
    await tester.pumpWidget(
      const CashoraApp(showSplash: false, requireAuth: false),
    );
    await tester.pumpAndSettle();

    final toggleButton = find.byIcon(Icons.dark_mode_outlined);
    expect(toggleButton, findsOneWidget);

    await tester.tap(toggleButton);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);
  });
}
