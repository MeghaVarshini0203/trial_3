import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cashora/screens/about_screen.dart';
import 'package:cashora/screens/contact_screen.dart';
import 'package:cashora/screens/help_faq_screen.dart';
import 'package:cashora/theme/app_theme.dart';

void main() {
  testWidgets('AboutScreen renders mission and shares app summary', (
    tester,
  ) async {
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
      MaterialApp(theme: AppTheme.light, home: const AboutScreen()),
    );

    expect(find.text('About Cashora'), findsOneWidget);
    expect(find.text('Share Cashora'), findsOneWidget);

    await tester.tap(find.text('Share Cashora'));
    await tester.pumpAndSettle();

    expect(copiedText, contains('Cashora — ATM Safety Education'));
  });

  testWidgets('HelpFaqScreen expands FAQ items', (tester) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const HelpFaqScreen()),
    );

    expect(find.text('Help & FAQ'), findsOneWidget);
    await tester.tap(
      find.text('Does Cashora ever ask for my ATM PIN, OTP, or card number?'),
    );
    await tester.pumpAndSettle();

    expect(
      find.textContaining('strictly an educational app'),
      findsOneWidget,
    );
  });

  testWidgets('ContactScreen displays official channels and copies contact', (
    tester,
  ) async {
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
      MaterialApp(theme: AppTheme.light, home: const ContactScreen()),
    );

    expect(find.text('Contact & Support'), findsOneWidget);
    expect(find.text('1930'), findsOneWidget);

    await tester.tap(find.byTooltip('Copy contact').first);
    await tester.pumpAndSettle();

    expect(copiedText, '1930');
  });
}
