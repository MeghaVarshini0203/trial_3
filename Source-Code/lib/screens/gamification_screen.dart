import 'package:material_ui/material_ui.dart';

import '../models/gamification_state.dart';
import '../providers/cashora_progress_controller.dart';
import '../services/gamification_service.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

/// Displays Cashora points, levels, streaks, badges, rewards, and challenges.
class GamificationScreen extends StatefulWidget {
  const GamificationScreen({
    super.key,
    required this.progress,
    this.gamificationService = const GamificationService(),
  });

  final CashoraProgressController progress;
  final GamificationService gamificationService;

  @override
  State<GamificationScreen> createState() => _GamificationScreenState();
}

class _GamificationScreenState extends State<GamificationScreen> {
  int _points = 0;
  int _streakDays = 0;
  Set<String> _claimedIds = <String>{};

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final streak =
        await widget.gamificationService.recordDailyActivity(DateTime.now());
    final data = await widget.gamificationService.load();
    if (mounted) {
      setState(() {
        _points = data.points;
        _streakDays = streak > 0 ? streak : data.streakDays;
        _claimedIds = data.claimedIds;
      });
    }
  }

  Future<void> _claimChallenge(GamificationChallenge challenge) async {
    final awarded = await widget.gamificationService.claimReward(
      rewardId: challenge.id,
      points: challenge.rewardPoints,
    );
    await _refresh();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            awarded
                ? 'Claimed +${challenge.rewardPoints} XP for "${challenge.title}"!'
                : 'Reward already claimed.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final level = GamificationLevel.forPoints(_points);
    final nextLevel = GamificationLevel.nextForPoints(_points);
    final levelProgress = nextLevel == null
        ? 1.0
        : (_points - level.minPoints) /
            (nextLevel.minPoints - level.minPoints);

    return ListenableBuilder(
      listenable: widget.progress,
      builder: (context, _) {
        final challenges = [
          GamificationChallenge(
            id: 'chal_first_lesson',
            title: 'Complete First Lesson',
            description: 'Explore at least 1 ATM safety module.',
            rewardPoints: 50,
            isEligible: widget.progress.exploredModulesCount >= 1,
            isClaimed: _claimedIds.contains('chal_first_lesson'),
          ),
          GamificationChallenge(
            id: 'chal_checklist_3',
            title: 'Pre-Visit Checker',
            description: 'Check at least 3 ATM safety checklist items.',
            rewardPoints: 50,
            isEligible: widget.progress.checklistCompletedCount >= 3,
            isClaimed: _claimedIds.contains('chal_checklist_3'),
          ),
          GamificationChallenge(
            id: 'chal_quiz_3',
            title: 'Quiz Challenger',
            description: 'Answer at least 3 quiz questions correctly.',
            rewardPoints: 100,
            isEligible: widget.progress.quizScore >= 3,
            isClaimed: _claimedIds.contains('chal_quiz_3'),
          ),
          GamificationChallenge(
            id: 'chal_bookmark_1',
            title: 'Safety Collector',
            description: 'Save at least 1 bookmark.',
            rewardPoints: 30,
            isEligible: widget.progress.bookmarks.isNotEmpty,
            isClaimed: _claimedIds.contains('chal_bookmark_1'),
          ),
        ];

        final badges = [
          GamificationBadge(
            id: 'badge_streak',
            title: 'Daily Streak ($_streakDays d)',
            icon: Icons.local_fire_department_outlined,
            isUnlocked: _streakDays >= 1,
          ),
          GamificationBadge(
            id: 'badge_spotter',
            title: 'Fraud Spotter',
            icon: Icons.shield_outlined,
            isUnlocked: _points >= 150,
          ),
          GamificationBadge(
            id: 'badge_master',
            title: 'Cashora Master',
            icon: Icons.workspace_premium_outlined,
            isUnlocked: _points >= 500,
          ),
        ];

        return Scaffold(
          appBar: AppBar(title: const Text('Rewards & Challenges')),
          body: ResponsiveLayout(
            builder: (context, _) {
              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.navy, AppColors.teal],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Level ${level.level} • ${level.title}',
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              '$_points XP',
                              style: const TextStyle(
                                color: AppColors.tealLight,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: levelProgress.clamp(0.0, 1.0),
                            minHeight: 8,
                            backgroundColor:
                                AppColors.white.withValues(alpha: 0.2),
                            color: AppColors.tealLight,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          nextLevel != null
                              ? '${nextLevel.minPoints - _points} XP to ${nextLevel.title} • Streak: $_streakDays day(s)'
                              : 'Max Level Reached • Streak: $_streakDays day(s)',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const CashoraSectionHeader(title: 'Badges & Rewards'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final badge in badges)
                        Chip(
                          avatar: Icon(
                            badge.icon,
                            size: 18,
                            color: badge.isUnlocked
                                ? colors.secondary
                                : colors.onSurfaceVariant,
                          ),
                          label: Text(badge.title),
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const CashoraSectionHeader(title: 'Active Challenges'),
                  const SizedBox(height: 10),
                  for (final challenge in challenges)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: CashoraCard(
                        child: Row(
                          children: [
                            CashoraIconBadge(
                              icon: challenge.isClaimed
                                  ? Icons.check_circle
                                  : Icons.emoji_events_outlined,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${challenge.title} (+${challenge.rewardPoints} XP)',
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    challenge.description,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            CashoraPrimaryButton(
                              label: challenge.isClaimed
                                  ? 'Claimed'
                                  : (challenge.isEligible ? 'Claim' : 'Locked'),
                              onPressed: (!challenge.isClaimed &&
                                      challenge.isEligible)
                                  ? () => _claimChallenge(challenge)
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
