import 'package:material_ui/material_ui.dart';

import '../models/achievement.dart';
import '../providers/cashora_progress_controller.dart';
import '../routes/app_routes.dart';
import '../services/local_storage_service.dart';
import '../services/notification_service.dart';
import '../theme/app_colors.dart';
import '../widgets/cashora_buttons.dart';
import '../widgets/cashora_card.dart';
import '../widgets/cashora_icon_badge.dart';
import '../widgets/cashora_section_header.dart';
import '../widgets/responsive_layout.dart';

/// Profile and Settings screen with learning statistics, achievements,
/// theme preferences, text-size controls, notification preferences, and reset-progress confirmation.
class SettingsScreen extends StatefulWidget {
  SettingsScreen({
    super.key,
    required this.progress,
    required this.themeMode,
    required this.onChangeThemeMode,
    required this.textScale,
    required this.onChangeTextScale,
    this.storageService = const LocalStorageService(),
    NotificationService? notificationService,
  }) : notificationService = notificationService ?? NotificationService();

  final CashoraProgressController progress;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onChangeThemeMode;
  final double textScale;
  final ValueChanged<double> onChangeTextScale;
  final LocalStorageService storageService;
  final NotificationService notificationService;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _learningReminder = false;
  bool _dailyTipReminder = false;
  int _reminderHour = 19;
  int _reminderMinute = 0;

  static const List<({String label, double scale})> _textSizes = [
    (label: 'Compact', scale: 0.9),
    (label: 'Standard', scale: 1.0),
    (label: 'Large', scale: 1.15),
    (label: 'XL', scale: 1.3),
  ];

  @override
  void initState() {
    super.initState();
    _loadNotificationPrefs();
  }

  Future<void> _loadNotificationPrefs() async {
    final prefs = await widget.storageService.loadNotificationPrefs();
    if (mounted) {
      setState(() {
        _learningReminder = prefs.learningReminder;
        _dailyTipReminder = prefs.dailyTip;
        _reminderHour = prefs.hour;
        _reminderMinute = prefs.minute;
      });
    }
  }

  Future<void> _saveNotificationPrefs() async {
    await widget.storageService.saveNotificationPrefs(
      learningReminder: _learningReminder,
      dailyTip: _dailyTipReminder,
      hour: _reminderHour,
      minute: _reminderMinute,
    );
    final granted = await widget.notificationService.applyPreferences(
      learningReminder: _learningReminder,
      dailyTip: _dailyTipReminder,
      hour: _reminderHour,
      minute: _reminderMinute,
    );
    if (!granted && mounted && (_learningReminder || _dailyTipReminder)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Notification permission is required to schedule local reminders.',
          ),
        ),
      );
    }
  }

  Future<void> _pickReminderTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _reminderHour, minute: _reminderMinute),
    );
    if (picked != null) {
      setState(() {
        _reminderHour = picked.hour;
        _reminderMinute = picked.minute;
      });
      await _saveNotificationPrefs();
    }
  }

  Future<void> _confirmResetProgress() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Reset Learning Progress?'),
          content: const Text(
            'This clears completed lessons, safety checklist items, and quiz scores. Your saved bookmarks will be preserved.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(backgroundColor: AppColors.error),
              child: const Text('Reset'),
            ),
          ],
        );
      },
    );

    if (confirmed ?? false) {
      await widget.progress.resetAllProgress();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Learning progress has been reset.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.progress,
      builder: (context, _) {
        final overallPct = (widget.progress.overallProgress * 100).round();
        final achievements = Achievement.evaluate(
          completedLessons: widget.progress.exploredModulesCount,
          totalLessons: CashoraProgressController.totalModules,
          checklistCount: widget.progress.checklistCompletedCount,
          totalChecklist: CashoraProgressController.totalChecklistItems,
          quizScore: widget.progress.quizScore,
          quizAnswered: widget.progress.quizAnsweredCount,
          bookmarkCount: widget.progress.bookmarks.length,
        );
        final unlocked = achievements.where((a) => a.isUnlocked).length;

        return Scaffold(
          appBar: AppBar(title: const Text('Profile & Settings')),
          body: ResponsiveLayout(
            builder: (context, _) {
              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  CashoraCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CashoraIconBadge(
                              icon: Icons.person_outline,
                              size: 48,
                              iconSize: 26,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Cashora Learner',
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  Text(
                                    'Readiness: $overallPct% • Achievements: $unlocked/${achievements.length}',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          children: [
                            Chip(
                              label: Text(
                                'Lessons: ${widget.progress.exploredModulesCount}/${CashoraProgressController.totalModules}',
                              ),
                            ),
                            Chip(
                              label: Text(
                                'Quiz Score: ${widget.progress.quizScore}/${CashoraProgressController.totalQuizQuestions}',
                              ),
                            ),
                            Chip(
                              label: Text(
                                'Bookmarks: ${widget.progress.bookmarks.length}',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        CashoraSecondaryButton(
                          label: 'Open Progress Dashboard',
                          icon: Icons.insights_outlined,
                          expand: true,
                          onPressed: () => Navigator.of(
                            context,
                          ).pushNamed(AppRoutes.progress),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const CashoraSectionHeader(title: 'Appearance'),
                  const SizedBox(height: 10),
                  CashoraCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Theme Mode', style: theme.textTheme.titleSmall),
                        const SizedBox(height: 8),
                        SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment(
                              value: ThemeMode.system,
                              label: Text('System'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.light,
                              label: Text('Light'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              label: Text('Dark'),
                            ),
                          ],
                          selected: {widget.themeMode},
                          onSelectionChanged: (selection) {
                            widget.onChangeThemeMode(selection.first);
                          },
                        ),
                        const SizedBox(height: 16),
                        Text('Text Size', style: theme.textTheme.titleSmall),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final option in _textSizes)
                              ChoiceChip(
                                label: Text(option.label),
                                selected:
                                    (widget.textScale - option.scale).abs() <
                                        0.01,
                                onSelected: (_) =>
                                    widget.onChangeTextScale(option.scale),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const CashoraSectionHeader(title: 'Notification Preferences'),
                  const SizedBox(height: 10),
                  CashoraCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        SwitchListTile(
                          title: const Text('Learning Reminders'),
                          subtitle: const Text(
                            'Optional reminder to continue ATM safety lessons',
                          ),
                          activeThumbColor: colors.secondary,
                          value: _learningReminder,
                          onChanged: (value) {
                            setState(() => _learningReminder = value);
                            _saveNotificationPrefs();
                          },
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Daily ATM Safety Tip'),
                          subtitle: const Text(
                            'Receive one short ATM safety tip per day',
                          ),
                          activeThumbColor: colors.secondary,
                          value: _dailyTipReminder,
                          onChanged: (value) {
                            setState(() => _dailyTipReminder = value);
                            _saveNotificationPrefs();
                          },
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: const Icon(Icons.access_time),
                          title: const Text('Reminder Time'),
                          subtitle: Text(
                            '${_reminderHour.toString().padLeft(2, '0')}:${_reminderMinute.toString().padLeft(2, '0')}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: _pickReminderTime,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const CashoraSectionHeader(title: 'Information & Support'),
                  const SizedBox(height: 10),
                  CashoraCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.account_circle_outlined),
                          title: const Text('Account & Session'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () =>
                              Navigator.of(context).pushNamed(AppRoutes.auth),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: const Icon(Icons.library_books_outlined),
                          title: const Text('Reference Library'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.of(
                            context,
                          ).pushNamed(AppRoutes.references),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: const Icon(Icons.help_outline),
                          title: const Text('Help & FAQ'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () =>
                              Navigator.of(context).pushNamed(AppRoutes.help),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: const Icon(Icons.contact_support_outlined),
                          title: const Text('Contact & Support'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.of(
                            context,
                          ).pushNamed(AppRoutes.contact),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: const Icon(Icons.info_outline),
                          title: const Text('About Cashora'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () =>
                              Navigator.of(context).pushNamed(AppRoutes.about),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const CashoraSectionHeader(title: 'Data & Progress'),
                  const SizedBox(height: 10),
                  CashoraCard(
                    child: CashoraSecondaryButton(
                      label: 'Reset Learning Progress',
                      icon: Icons.restart_alt,
                      expand: true,
                      onPressed: _confirmResetProgress,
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
