import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/models/bookmark_item.dart';
import 'package:cashora/providers/cashora_progress_controller.dart';
import 'package:cashora/services/learning_guide_service.dart';
import 'package:cashora/services/local_storage_service.dart';
import 'package:cashora/services/onboarding_service.dart';

void main() {
  test(
    'LocalStorageService and CashoraProgressController persist all user data without overwriting existing keys',
    () async {
      SharedPreferences.setMockInitialValues({
        'cashora_onboarding_completed': true,
        'cashora_learning_guide_completed': true,
      });

      const onboarding = OnboardingService();
      const learningGuide = LearningGuideService();
      const storage = LocalStorageService();

      final controller = CashoraProgressController(storageService: storage);
      addTearDown(controller.dispose);

      controller.markModuleExplored('fundamentals');
      controller.toggleChecklistItem(0, true);
      controller.toggleChecklistItem(2, true);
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
      await storage.saveThemeMode(ThemeMode.dark);

      // Reload into fresh controller & services
      final reloaded = CashoraProgressController(storageService: storage);
      addTearDown(reloaded.dispose);
      await reloaded.loadAll();

      expect(await onboarding.isCompleted(), isTrue);
      expect(await learningGuide.isCompleted(), isTrue);
      expect(await storage.loadThemeMode(), ThemeMode.dark);
      expect(reloaded.exploredModuleIds, contains('fundamentals'));
      expect(reloaded.checkedChecklistItems, containsAll([0, 2]));
      expect(reloaded.quizScore, 3);
      expect(reloaded.quizAnswers[0], 1);
      expect(reloaded.bookmarks.length, 1);
    },
  );
}
