import 'package:material_ui/material_ui.dart';

/// Material Design 3 theme configuration for Cashora using Navy Blue, Teal, and White.
abstract final class AppTheme {
  static const Color navyPrimary = Color(0xFF0F2744);
  static const Color tealSecondary = Color(0xFF0D9488);
  static const Color whiteSurface = Color(0xFFFFFFFF);
  static const Color lightBackground = Color(0xFFF4F7FA);
  static const Color darkBackground = Color(0xFF0A1422);
  static const Color darkSurface = Color(0xFF122136);

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: navyPrimary,
      brightness: Brightness.light,
      primary: navyPrimary,
      secondary: tealSecondary,
      tertiary: const Color(0xFF14B8A6),
      surface: whiteSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: navyPrimary,
        foregroundColor: whiteSurface,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: whiteSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: navyPrimary.withValues(alpha: 0.08)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: whiteSurface,
        indicatorColor: tealSecondary.withValues(alpha: 0.16),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: navyPrimary);
          }
          return const IconThemeData(color: Color(0xFF52657A));
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: tealSecondary,
          foregroundColor: whiteSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: tealSecondary,
      brightness: Brightness.dark,
      primary: const Color(0xFF38BDF8),
      secondary: const Color(0xFF2DD4BF),
      tertiary: tealSecondary,
      surface: darkSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: darkSurface,
        foregroundColor: whiteSurface,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: whiteSurface.withValues(alpha: 0.08)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: darkSurface,
        indicatorColor: const Color(0xFF2DD4BF).withValues(alpha: 0.20),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF0D9488),
          foregroundColor: whiteSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
