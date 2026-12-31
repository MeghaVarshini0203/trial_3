import 'package:material_ui/material_ui.dart';

/// Top-level navigation destinations in the Cashora shell.
enum CashoraTab {
  home(
    route: '/home',
    label: 'Home',
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
  ),
  modules(
    route: '/modules',
    label: 'Modules',
    icon: Icons.shield_outlined,
    selectedIcon: Icons.shield,
  ),
  fraud(
    route: '/fraud',
    label: 'Fraud',
    icon: Icons.gpp_maybe_outlined,
    selectedIcon: Icons.gpp_maybe,
  ),
  checklist(
    route: '/checklist',
    label: 'Checklist',
    icon: Icons.checklist_outlined,
    selectedIcon: Icons.checklist,
  ),
  quiz(
    route: '/quiz',
    label: 'Quiz',
    icon: Icons.quiz_outlined,
    selectedIcon: Icons.quiz,
  );

  const CashoraTab({
    required this.route,
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String route;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// Named route constants for Cashora navigation architecture.
abstract final class AppRoutes {
  static const String root = '/';
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String modules = '/modules';
  static const String fraud = '/fraud';
  static const String rights = '/rights';
  static const String solutions = '/solutions';
  static const String emergency = '/emergency';
  static const String learningGuide = '/learning-guide';
  static const String bookmarks = '/bookmarks';
  static const String search = '/search';
  static const String dailyTips = '/daily-tips';
  static const String progress = '/progress';
  static const String settings = '/settings';
  static const String references = '/references';
  static const String about = '/about';
  static const String help = '/help';
  static const String contact = '/contact';
  static const String activities = '/activities';
  static const String rewards = '/rewards';
  static const String auth = '/auth';
  static const String checklist = '/checklist';
  static const String quiz = '/quiz';
}
