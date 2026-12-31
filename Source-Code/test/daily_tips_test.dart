import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cashora/models/daily_safety_tip.dart';
import 'package:cashora/providers/cashora_progress_controller.dart';
import 'package:cashora/screens/daily_tips_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  testWidgets(
    'DailyTipsScreen displays today tip, previous tips, category filter, and share action',
    (tester) async {
      final controller = CashoraProgressController();
      addTearDown(controller.dispose);

      String? copiedText;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copiedText = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(() {
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        );
      });

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: DailyTipsScreen(progress: controller),
        ),
      );

      expect(DailySafetyTip.catalog.length, 6);
      expect(find.text('Tug the Card Reader Bezel'), findsOneWidget);
      expect(find.text('Browse Previous Tips'), findsOneWidget);
      expect(find.text('Shield the Keypad Every Time'), findsOneWidget);

      await tester.tap(find.byTooltip('Share today tip'));
      await tester.pumpAndSettle();

      expect(copiedText, contains('Tug the Card Reader Bezel'));
      expect(
        find.textContaining('Copied tip "Tug the Card Reader Bezel"'),
        findsOneWidget,
      );

      await tester.tap(find.widgetWithText(ChoiceChip, 'Surroundings'));
      await tester.pumpAndSettle();

      expect(find.text('Prefer Bank-Branch ATMs'), findsOneWidget);
      expect(find.text('Shield the Keypad Every Time'), findsNothing);
    },
  );
}
