import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Snapshot of persisted learning progress and quiz results.
class StoredProgressState {
  const StoredProgressState({
    required this.completedLessons,
    required this.checklistItems,
    required this.quizAnswers,
    required this.quizScore,
  });

  final Set<String> completedLessons;
  final Set<int> checklistItems;
  final Map<int, int> quizAnswers;
  final int quizScore;
}

/// Unified local storage service for Cashora using SharedPreferences.
/// Preserves existing keys for onboarding, bookmarks, and learning guide.
class LocalStorageService {
  const LocalStorageService();

  static const String _completedLessonsKey = 'cashora_completed_lessons_v1';
  static const String _checklistItemsKey = 'cashora_checklist_items_v1';
  static const String _quizAnswersKey = 'cashora_quiz_answers_v1';
  static const String _quizScoreKey = 'cashora_quiz_score_v1';
  static const String _themeModeKey = 'cashora_theme_mode_v1';
  static const String _textScaleKey = 'cashora_text_scale_v1';
  static const String _learningReminderKey = 'cashora_learning_reminder_v1';
  static const String _dailyTipNotifyKey = 'cashora_daily_tip_notify_v1';
  static const String _reminderHourKey = 'cashora_reminder_hour_v1';
  static const String _reminderMinuteKey = 'cashora_reminder_minute_v1';

  Future<StoredProgressState> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final lessons =
        prefs.getStringList(_completedLessonsKey)?.toSet() ?? <String>{};
    final checklistRaw = prefs.getStringList(_checklistItemsKey) ?? <String>[];
    final checklist = checklistRaw
        .map(int.tryParse)
        .whereType<int>()
        .toSet();

    final answersJson = prefs.getString(_quizAnswersKey);
    final quizAnswers = <int, int>{};
    if (answersJson != null && answersJson.isNotEmpty) {
      final decoded = jsonDecode(answersJson) as Map<String, dynamic>;
      for (final entry in decoded.entries) {
        final key = int.tryParse(entry.key);
        final value = entry.value;
        if (key != null && value is int) {
          quizAnswers[key] = value;
        }
      }
    }

    final quizScore = prefs.getInt(_quizScoreKey) ?? 0;

    return StoredProgressState(
      completedLessons: lessons,
      checklistItems: checklist,
      quizAnswers: quizAnswers,
      quizScore: quizScore,
    );
  }

  Future<void> saveCompletedLessons(Set<String> lessonIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedLessonsKey, lessonIds.toList());
  }

  Future<void> saveChecklistItems(Set<int> indices) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _checklistItemsKey,
      indices.map((i) => i.toString()).toList(),
    );
  }

  Future<void> saveQuizResults(Map<int, int> answers, int score) async {
    final prefs = await SharedPreferences.getInstance();
    final stringKeyMap = <String, int>{
      for (final entry in answers.entries) entry.key.toString(): entry.value,
    };
    await prefs.setString(_quizAnswersKey, jsonEncode(stringKeyMap));
    await prefs.setInt(_quizScoreKey, score);
  }

  Future<ThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_themeModeKey);
    return switch (raw) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeModeKey, mode.name);
  }

  Future<double> loadTextScale() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_textScaleKey) ?? 1.0;
  }

  Future<void> saveTextScale(double scale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_textScaleKey, scale);
  }

  Future<({bool learningReminder, bool dailyTip, int hour, int minute})>
      loadNotificationPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      learningReminder: prefs.getBool(_learningReminderKey) ?? false,
      dailyTip: prefs.getBool(_dailyTipNotifyKey) ?? false,
      hour: prefs.getInt(_reminderHourKey) ?? 19,
      minute: prefs.getInt(_reminderMinuteKey) ?? 0,
    );
  }

  Future<void> saveNotificationPrefs({
    required bool learningReminder,
    required bool dailyTip,
    required int hour,
    required int minute,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_learningReminderKey, learningReminder);
    await prefs.setBool(_dailyTipNotifyKey, dailyTip);
    await prefs.setInt(_reminderHourKey, hour);
    await prefs.setInt(_reminderMinuteKey, minute);
  }

  Future<void> clearLearningProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_completedLessonsKey);
    await prefs.remove(_checklistItemsKey);
    await prefs.remove(_quizAnswersKey);
    await prefs.remove(_quizScoreKey);
  }
}
