import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color background = Color(0xFF0B1220);
  static const Color surface = Color(0xFF141F30);
  static const Color surfaceRaised = Color(0xFF1B2A40);
  static const Color primary = Color(0xFF168BFF);
  static const Color primaryMuted = Color(0xFF173E68);
  static const Color textPrimary = Color(0xFFF2F6FC);
  static const Color textSecondary = Color(0xFF9EACC0);
  static const Color divider = Color(0xFF26364B);
  static const Color danger = Color(0xFFFF7272);
}

abstract final class AppTheme {
  static ThemeData get dark {
    const scheme = ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.primary,
      surface: AppColors.surface,
      error: AppColors.danger,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: AppColors.textPrimary,
      onError: Colors.white,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      cardColor: AppColors.surface,
      dividerColor: AppColors.divider,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primaryMuted,
      ),
    );
  }
}
