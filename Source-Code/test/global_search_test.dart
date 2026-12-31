import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cashora/models/global_search_item.dart';
import 'package:cashora/providers/cashora_progress_controller.dart';
import 'package:cashora/screens/global_search_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  testWidgets(
    'GlobalSearchScreen shows suggestions, matching results across all sources, and no-results state',
    (tester) async {
      final controller = CashoraProgressController();
      addTearDown(controller.dispose);
      String? navigatedRoute;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: GlobalSearchScreen(
            progress: controller,
            onNavigateRoute: (route) => navigatedRoute = route,
          ),
        ),
      );

      expect(find.text('Suggested Searches'), findsOneWidget);
      expect(find.text('skimming'), findsOneWidget);

      // Tap suggestion chip
      await tester.tap(find.text('skimming'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Matching Results'), findsOneWidget);
      expect(find.text('Inspecting the ATM & Card Reader'), findsOneWidget);
      expect(find.text('Card Skimming'), findsOneWidget);

      // Test no-results message
      await tester.enterText(find.byType(TextField), 'xyznonexistent');
      await tester.pumpAndSettle();

      expect(find.text('No matching results found'), findsOneWidget);

      await tester.tap(find.text('Clear Search'));
      await tester.pumpAndSettle();
      expect(find.text('Suggested Searches'), findsOneWidget);

      // Verify solution & customer-right search + navigation
      await tester.enterText(find.byType(TextField), 'T + 5');
      await tester.pumpAndSettle();
      expect(
        find.text('Failed ATM Transactions (T + 5 Days)'),
        findsOneWidget,
      );

      await tester.tap(find.text('Failed ATM Transactions (T + 5 Days)'));
      await tester.pumpAndSettle();
      expect(navigatedRoute, '/rights');
      expect(GlobalSearchIndex.allItems.length, greaterThanOrEqualTo(25));
    },
  );
}
