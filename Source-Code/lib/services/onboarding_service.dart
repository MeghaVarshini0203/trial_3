import 'package:shared_preferences/shared_preferences.dart';

/// Persists and reads Cashora onboarding completion status locally.
class OnboardingService {
  const OnboardingService();

  static const String _completedKey = 'cashora_onboarding_completed';

  Future<bool> isCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_completedKey) ?? false;
  }

  Future<void> setCompleted(bool completed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_completedKey, completed);
  }
}
