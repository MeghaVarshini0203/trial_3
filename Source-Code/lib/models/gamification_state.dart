import 'package:material_ui/material_ui.dart';

/// Represents a progression level in Cashora's gamification system.
class GamificationLevel {
  const GamificationLevel({
    required this.level,
    required this.title,
    required this.minPoints,
  });

  final int level;
  final String title;
  final int minPoints;

  static const List<GamificationLevel> tiers = [
    GamificationLevel(level: 1, title: 'ATM Novice', minPoints: 0),
    GamificationLevel(level: 2, title: 'Vigilant User', minPoints: 50),
    GamificationLevel(level: 3, title: 'Fraud Spotter', minPoints: 150),
    GamificationLevel(level: 4, title: 'Safety Guardian', minPoints: 300),
    GamificationLevel(level: 5, title: 'Cashora Master', minPoints: 500),
  ];

  static GamificationLevel forPoints(int points) {
    var current = tiers.first;
    for (final tier in tiers) {
      if (points >= tier.minPoints) {
        current = tier;
      }
    }
    return current;
  }

  static GamificationLevel? nextForPoints(int points) {
    for (final tier in tiers) {
      if (points < tier.minPoints) {
        return tier;
      }
    }
    return null;
  }
}

/// Represents a rewardable challenge in Cashora.
class GamificationChallenge {
  const GamificationChallenge({
    required this.id,
    required this.title,
    required this.description,
    required this.rewardPoints,
    required this.isEligible,
    required this.isClaimed,
  });

  final String id;
  final String title;
  final String description;
  final int rewardPoints;
  final bool isEligible;
  final bool isClaimed;
}

/// Represents a gamification badge.
class GamificationBadge {
  const GamificationBadge({
    required this.id,
    required this.title,
    required this.icon,
    required this.isUnlocked,
  });

  final String id;
  final String title;
  final IconData icon;
  final bool isUnlocked;
}
