import 'package:shared_preferences/shared_preferences.dart';

/// Persists Cashora gamification points, streaks, and claimed rewards
/// while strictly preventing duplicate reward claims.
class GamificationService {
  const GamificationService();

  static const String _pointsKey = 'cashora_xp_points_v1';
  static const String _streakKey = 'cashora_streak_days_v1';
  static const String _lastDateKey = 'cashora_streak_last_date_v1';
  static const String _claimedKey = 'cashora_claimed_rewards_v1';

  Future<({int points, int streakDays, Set<String> claimedIds})> load() async {
    final prefs = await SharedPreferences.getInstance();
    final points = prefs.getInt(_pointsKey) ?? 0;
    final streakDays = prefs.getInt(_streakKey) ?? 0;
    final claimed = prefs.getStringList(_claimedKey)?.toSet() ?? <String>{};
    return (points: points, streakDays: streakDays, claimedIds: claimed);
  }

  /// Claims a reward once; returns `true` if newly awarded, `false` if duplicate.
  Future<bool> claimReward({
    required String rewardId,
    required int points,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final claimed = prefs.getStringList(_claimedKey)?.toSet() ?? <String>{};
    if (claimed.contains(rewardId)) {
      return false;
    }
    claimed.add(rewardId);
    final currentPoints = prefs.getInt(_pointsKey) ?? 0;
    await prefs.setStringList(_claimedKey, claimed.toList());
    await prefs.setInt(_pointsKey, currentPoints + points);
    return true;
  }

  Future<int> recordDailyActivity(DateTime today) async {
    final prefs = await SharedPreferences.getInstance();
    final todayStr = _formatDate(today);
    final lastStr = prefs.getString(_lastDateKey);
    var streak = prefs.getInt(_streakKey) ?? 0;

    if (lastStr == todayStr) {
      return streak == 0 ? 1 : streak;
    }

    final yesterdayStr = _formatDate(today.subtract(const Duration(days: 1)));
    if (lastStr == yesterdayStr) {
      streak = streak + 1;
    } else {
      streak = 1;
    }

    await prefs.setString(_lastDateKey, todayStr);
    await prefs.setInt(_streakKey, streak);
    return streak;
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
