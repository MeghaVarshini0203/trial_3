import 'package:material_ui/material_ui.dart';

/// Represents an unlockable learning achievement in Cashora.
class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.isUnlocked,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final bool isUnlocked;

  static List<Achievement> evaluate({
    required int completedLessons,
    required int totalLessons,
    required int checklistCount,
    required int totalChecklist,
    required int quizScore,
    required int quizAnswered,
    required int bookmarkCount,
  }) {
    return [
      Achievement(
        id: 'first_lesson',
        title: 'Safety Starter',
        description: 'Complete your first ATM safety lesson.',
        icon: Icons.school_outlined,
        isUnlocked: completedLessons >= 1,
      ),
      Achievement(
        id: 'all_lessons',
        title: 'ATM Safety Scholar',
        description: 'Complete all $totalLessons ATM safety modules.',
        icon: Icons.workspace_premium_outlined,
        isUnlocked: completedLessons >= totalLessons && totalLessons > 0,
      ),
      Achievement(
        id: 'checklist_pro',
        title: 'Pre-Visit Pro',
        description: 'Complete all $totalChecklist pre-visit checklist items.',
        icon: Icons.checklist_rtl,
        isUnlocked: checklistCount >= totalChecklist && totalChecklist > 0,
      ),
      Achievement(
        id: 'quiz_ace',
        title: 'Fraud Defender',
        description: 'Answer at least 3 quiz questions correctly.',
        icon: Icons.verified_outlined,
        isUnlocked: quizScore >= 3,
      ),
      Achievement(
        id: 'collector',
        title: 'Prepared Saver',
        description: 'Bookmark a lesson, safety tip, or customer right.',
        icon: Icons.bookmark_added_outlined,
        isUnlocked: bookmarkCount >= 1 && quizAnswered >= 0,
      ),
    ];
  }
}
