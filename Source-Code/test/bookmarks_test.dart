import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/app.dart';
import 'package:cashora/models/bookmark_item.dart';
import 'package:cashora/providers/cashora_progress_controller.dart';
import 'package:cashora/services/bookmark_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'cashora_onboarding_completed': true,
    });
  });

  test(
    'CashoraProgressController persists bookmarks for lessons, tips, and customer rights',
    () async {
      final controller = CashoraProgressController();
      addTearDown(controller.dispose);

      await controller.toggleBookmark(
        const BookmarkItem(
          id: 'lesson_hardware',
          type: BookmarkType.lesson,
          title: 'Inspecting the ATM & Card Reader',
          subtitle: 'Hardware Safety',
          detail: 'Explanation & example',
        ),
      );
      await controller.toggleBookmark(
        const BookmarkItem(
          id: 'right_failed_transactions',
          type: BookmarkType.customerRight,
          title: 'Failed ATM Transactions (T + 5 Days)',
          subtitle: 'Failed Transactions',
          detail: 'RBI/2019-20/67',
        ),
      );

      final reloaded = CashoraProgressController(
        bookmarkService: const BookmarkService(),
      );
      addTearDown(reloaded.dispose);
      await reloaded.loadBookmarks();

      expect(reloaded.bookmarks.length, 2);
      expect(reloaded.isBookmarked('lesson_hardware'), isTrue);
      expect(reloaded.isBookmarked('right_failed_transactions'), isTrue);

      await reloaded.removeBookmark('lesson_hardware');
      expect(reloaded.bookmarks.length, 1);
      expect(reloaded.isBookmarked('lesson_hardware'), isFalse);
    },
  );

  testWidgets(
    'Bookmarking Daily Safety Tip displays in Saved Bookmarks and supports removal',
    (tester) async {
      await tester.pumpWidget(
        const CashoraApp(showSplash: false, requireAuth: false),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.byTooltip('Bookmark tip'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.byTooltip('Bookmark tip'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Bookmark tip'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Saved Bookmarks'));
      await tester.pumpAndSettle();

      expect(find.text('Saved Bookmarks'), findsOneWidget);
      expect(find.text('Daily Safety Tip #1'), findsOneWidget);

      await tester.tap(find.byTooltip('Remove bookmark'));
      await tester.pumpAndSettle();

      expect(find.text('No saved bookmarks yet'), findsOneWidget);
    },
  );
}
