import 'package:flutter/material.dart';

/// Central palette for the whole app.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFFF6F4F1);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF181820);
  static const Color inkSoft = Color(0xFF3F3F4A);
  static const Color muted = Color(0xFF8A8994);
  static const Color line = Color(0xFFECE8E3);
  static const Color accent = Color(0xFFE5403A);
  static const Color accentDark = Color(0xFFB9231E);
  static const Color accentSoft = Color(0xFFFFECEA);
  static const Color navy = Color(0xFF1E2433);
  static const Color gold = Color(0xFFF3A45C);
  static const Color green = Color(0xFF2E9E6B);
}

/// Typography helpers so every screen shares the same rhythm.
class AppText {
  AppText._();

  static const String serif = 'merriw';
  static const String sans = 'nunito';

  static TextStyle heading(
    double size, {
    FontWeight weight = FontWeight.w900,
    Color color = AppColors.ink,
    double height = 1.18,
    double letterSpacing = -0.4,
  }) {
    return TextStyle(
      fontFamily: serif,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle body(
    double size, {
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.inkSoft,
    double height = 1.55,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontFamily: sans,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle label(
    double size, {
    FontWeight weight = FontWeight.w700,
    Color color = AppColors.muted,
    double letterSpacing = 0.2,
  }) {
    return TextStyle(
      fontFamily: sans,
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
    );
  }
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final base = ThemeData(useMaterial3: true, brightness: Brightness.light);
    final bodyTheme = base.textTheme.apply(
      fontFamily: AppText.sans,
      bodyColor: AppColors.ink,
      displayColor: AppColors.ink,
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.accent,
        brightness: Brightness.light,
      ).copyWith(
        primary: AppColors.accent,
        secondary: AppColors.gold,
        surface: AppColors.surface,
      ),
      textTheme: bodyTheme.copyWith(
        displayLarge: AppText.heading(48),
        displayMedium: AppText.heading(38),
        displaySmall: AppText.heading(30),
        headlineLarge: AppText.heading(28),
        headlineMedium: AppText.heading(24),
        headlineSmall: AppText.heading(21),
        titleLarge: AppText.heading(19),
        titleMedium: AppText.body(15, weight: FontWeight.w700),
        bodyLarge: AppText.body(16),
        bodyMedium: AppText.body(14),
        labelLarge: AppText.label(13, weight: FontWeight.w800),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: AppColors.ink),
        titleTextStyle: TextStyle(
          fontFamily: AppText.serif,
          fontSize: 22,
          fontWeight: FontWeight.w900,
          color: AppColors.ink,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.line,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.ink,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        contentTextStyle: AppText.body(14, color: Colors.white),
      ),
      splashColor: AppColors.accent.withValues(alpha: 0.06),
      highlightColor: Colors.transparent,
    );
  }
}
