import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cashora/models/reference_resource.dart';
import 'package:cashora/screens/reference_library_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  testWidgets(
    'ReferenceLibraryScreen displays verified resources, filters by category, and copies links',
    (tester) async {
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
          home: const ReferenceLibraryScreen(),
        ),
      );

      expect(ReferenceResource.catalog.length, 10);
      expect(find.text('Reference Library'), findsOneWidget);
      expect(
        find.textContaining('External Resource Safety:'),
        findsOneWidget,
      );

      await tester.scrollUntilVisible(
        find.widgetWithText(ChoiceChip, 'Emergency Reporting'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(
        find.widgetWithText(ChoiceChip, 'Emergency Reporting'),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ChoiceChip, 'Emergency Reporting'));
      await tester.pumpAndSettle();

      expect(
        find.text('RBI Integrated Ombudsman Portal (CMS)'),
        findsOneWidget,
      );
      expect(
        find.text('National Cyber Crime Reporting Portal'),
        findsOneWidget,
      );

      await tester.tap(find.byTooltip('Copy resource').first);
      await tester.pumpAndSettle();

      expect(copiedText, 'https://cms.rbi.org.in');
    },
  );
}
