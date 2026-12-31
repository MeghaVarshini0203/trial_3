import 'package:shared_preferences/shared_preferences.dart';

/// Persists Cashora's illustrated learning guide completion status locally.
class LearningGuideService {
  const LearningGuideService();

  static const String _completedKey = 'cashora_learning_guide_completed';

  Future<bool> isCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_completedKey) ?? false;
  }

  Future<void> setCompleted(bool completed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_completedKey, completed);
  }
}
