import 'package:material_ui/material_ui.dart';

import 'providers/cashora_progress_controller.dart';
import 'core/app_constants.dart';
import 'routes/app_routes.dart';
import 'screens/about_screen.dart';
import 'screens/activities_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/bookmarks_screen.dart';
import 'screens/checklist_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/customer_rights_screen.dart';
import 'screens/daily_tips_screen.dart';
import 'screens/emergency_guide_screen.dart';
import 'screens/fraud_awareness_screen.dart';
import 'screens/gamification_screen.dart';
import 'screens/global_search_screen.dart';
import 'screens/help_faq_screen.dart';
import 'screens/home_screen.dart';
import 'screens/learning_guide_screen.dart';
import 'screens/modules_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/progress_dashboard_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/reference_library_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/solutions_screen.dart';
import 'screens/splash_screen.dart';
import 'services/auth_service.dart';
import 'services/local_storage_service.dart';
import 'services/onboarding_service.dart';
import 'theme/app_theme.dart';

class CashoraApp extends StatefulWidget {
  const CashoraApp({
    super.key,
    this.showSplash = true,
    this.requireAuth = true,
    this.splashDuration = AppConstants.splashDuration,
    this.onboardingService = const OnboardingService(),
    this.storageService = const LocalStorageService(),
  });

  final bool showSplash;
  final bool requireAuth;
  final Duration splashDuration;
  final OnboardingService onboardingService;
  final LocalStorageService storageService;

  @override
  State<CashoraApp> createState() => _CashoraAppState();
}

class _CashoraAppState extends State<CashoraApp> {
  ThemeMode _themeMode = ThemeMode.system;
  double _textScale = 1.0;
  int _selectedIndex = 0;
  late bool _showingSplash = widget.showSplash;
  bool _onboardingChecked = false;
  bool _onboardingCompleted = false;
  final CashoraProgressController _progressController =
      CashoraProgressController();
  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _progressController.dispose();
    _authService.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadStartupState();
  }

  Future<void> _loadStartupState() async {
    final completed = await widget.onboardingService.isCompleted();
    final savedTheme = await widget.storageService.loadThemeMode();
    final savedScale = await widget.storageService.loadTextScale();
    await Future.wait([
      _progressController.loadAll(),
      _authService.restoreSession(),
    ]);
    if (mounted) {
      setState(() {
        _onboardingCompleted = completed;
        _themeMode = savedTheme;
        _textScale = savedScale;
        _onboardingChecked = true;
      });
    }
  }

  void _selectTab(CashoraTab tab) {
    setState(() {
      _selectedIndex = tab.index;
    });
  }

  void _setThemeMode(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
    widget.storageService.saveThemeMode(mode);
  }

  void _setTextScale(double scale) {
    setState(() {
      _textScale = scale;
    });
    widget.storageService.saveTextScale(scale);
  }

  void _toggleTheme() {
    final nextMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    _setThemeMode(nextMode);
  }

  void _completeSplash() {
    if (_showingSplash) {
      setState(() {
        _showingSplash = false;
      });
    }
  }

  Future<void> _completeOnboarding() async {
    await widget.onboardingService.setCompleted(true);
    if (mounted) {
      setState(() {
        _onboardingCompleted = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onNavigateTab: _selectTab,
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
        progress: _progressController,
      ),
      ModulesScreen(progress: _progressController),
      const FraudAwarenessScreen(),
      ChecklistScreen(progress: _progressController),
      QuizScreen(progress: _progressController),
    ];

    return ListenableBuilder(
      listenable: _authService,
      builder: (context, _) {
        final Widget activeScreen;
        if (_showingSplash || !_onboardingChecked) {
          activeScreen = SplashScreen(
            key: const ValueKey('cashora-splash'),
            duration: widget.splashDuration,
            onFinished: _completeSplash,
          );
        } else if (!_onboardingCompleted) {
          activeScreen = OnboardingScreen(
            key: const ValueKey('cashora-onboarding'),
            onComplete: _completeOnboarding,
          );
        } else if (widget.requireAuth && !_authService.isSignedIn) {
          activeScreen = AuthScreen(
            key: const ValueKey('cashora-auth'),
            authService: _authService,
          );
        } else {
          activeScreen = _CashoraShell(
            key: const ValueKey('cashora-shell'),
            selectedIndex: _selectedIndex,
            onSelectIndex: (index) => setState(() => _selectedIndex = index),
            destinations: destinations,
          );
        }

        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _themeMode,
          builder: (context, child) {
            final media = MediaQuery.of(context);
            final effectiveScale =
                (media.textScaler.scale(1.0) * _textScale).clamp(0.85, 1.45);
            return MediaQuery(
              data: media.copyWith(textScaler: TextScaler.linear(effectiveScale)),
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: activeScreen,
          ),
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.rights) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => CustomerRightsScreen(progress: _progressController),
          );
        }
        if (settings.name == AppRoutes.bookmarks) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => BookmarksScreen(progress: _progressController),
          );
        }
        if (settings.name == AppRoutes.search) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => GlobalSearchScreen(progress: _progressController),
          );
        }
        if (settings.name == AppRoutes.dailyTips) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => DailyTipsScreen(progress: _progressController),
          );
        }
        if (settings.name == AppRoutes.progress) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) =>
                ProgressDashboardScreen(progress: _progressController),
          );
        }
        if (settings.name == AppRoutes.settings) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => SettingsScreen(
              progress: _progressController,
              themeMode: _themeMode,
              onChangeThemeMode: _setThemeMode,
              textScale: _textScale,
              onChangeTextScale: _setTextScale,
            ),
          );
        }
        if (settings.name == AppRoutes.references) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const ReferenceLibraryScreen(),
          );
        }
        if (settings.name == AppRoutes.about) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const AboutScreen(),
          );
        }
        if (settings.name == AppRoutes.help) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const HelpFaqScreen(),
          );
        }
        if (settings.name == AppRoutes.contact) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const ContactScreen(),
          );
        }
        if (settings.name == AppRoutes.activities) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const ActivitiesScreen(),
          );
        }
        if (settings.name == AppRoutes.rewards) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => GamificationScreen(progress: _progressController),
          );
        }
        if (settings.name == AppRoutes.auth) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => AuthScreen(authService: _authService),
          );
        }
        if (settings.name == AppRoutes.solutions) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const SolutionsScreen(),
          );
        }
        if (settings.name == AppRoutes.emergency) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const EmergencyGuideScreen(),
          );
        }
        if (settings.name == AppRoutes.learningGuide) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const LearningGuideScreen(),
          );
        }
        final tabIndex = switch (settings.name) {
          AppRoutes.modules => CashoraTab.modules.index,
          AppRoutes.fraud => CashoraTab.fraud.index,
          AppRoutes.checklist => CashoraTab.checklist.index,
          AppRoutes.quiz => CashoraTab.quiz.index,
          _ => CashoraTab.home.index,
        };
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => _CashoraShell(
            selectedIndex: tabIndex,
            onSelectIndex: (index) => setState(() => _selectedIndex = index),
            destinations: destinations,
          ),
        );
      },
    );
      },
    );
  }
}

class _CashoraShell extends StatelessWidget {
  const _CashoraShell({
    super.key,
    required this.selectedIndex,
    required this.onSelectIndex,
    required this.destinations,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelectIndex;
  final List<Widget> destinations;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useRail = constraints.maxWidth >= 720;
        final body = AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          child: KeyedSubtree(
            key: ValueKey<int>(selectedIndex),
            child: destinations[selectedIndex],
          ),
        );

        if (useRail) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onSelectIndex,
                  labelType: NavigationRailLabelType.all,
                  destinations: [
                    for (final tab in CashoraTab.values)
                      NavigationRailDestination(
                        icon: Icon(tab.icon),
                        selectedIcon: Icon(tab.selectedIcon),
                        label: Text(tab.label),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            ),
          );
        }

        return Scaffold(
          body: body,
          bottomNavigationBar: NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: onSelectIndex,
            destinations: [
              for (final tab in CashoraTab.values)
                NavigationDestination(
                  icon: Icon(tab.icon),
                  selectedIcon: Icon(tab.selectedIcon),
                  label: tab.label,
                ),
            ],
          ),
        );
      },
    );
  }
}
