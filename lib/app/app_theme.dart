import 'package:flutter/material.dart';

/// Central HEX palette.
///
/// Edit the string values below to rebrand the application. All values use
/// #RRGGBB; alpha is added as fully opaque when converted to Flutter Color.
abstract final class AppColors {
  static const String backgroundHex = '#0B1220';
  static const String surfaceHex = '#151F30';
  static const String surfaceElevatedHex = '#1C2A3D';
  static const String primaryHex = '#168BFF';
  static const String primaryHoverHex = '#40A3FF';
  static const String primaryMutedHex = '#173E68';
  static const String textPrimaryHex = '#F2F6FC';
  static const String textSecondaryHex = '#9BAEC4';
  static const String borderHex = '#29394F';
  static const String successHex = '#27C98B';
  static const String warningHex = '#FFB547';
  static const String errorHex = '#F06464';

  static Color fromHex(String hex) {
    final normalized = hex.replaceFirst('#', '');
    if (!RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(normalized)) {
      throw FormatException('Expected HEX color in #RRGGBB format: $hex');
    }
    return Color(0xFF000000 | int.parse(normalized, radix: 16));
  }

  static Color get background => fromHex(backgroundHex);
  static Color get surface => fromHex(surfaceHex);
  static Color get surfaceElevated => fromHex(surfaceElevatedHex);
  static Color get primary => fromHex(primaryHex);
  static Color get primaryHover => fromHex(primaryHoverHex);
  static Color get primaryMuted => fromHex(primaryMutedHex);
  static Color get textPrimary => fromHex(textPrimaryHex);
  static Color get textSecondary => fromHex(textSecondaryHex);
  static Color get border => fromHex(borderHex);
  static Color get success => fromHex(successHex);
  static Color get warning => fromHex(warningHex);
  static Color get error => fromHex(errorHex);

  // Compatibility aliases for existing scaffold widgets.
  static Color get divider => border;
  static Color get danger => error;
}

abstract final class AppTheme {
  static ThemeData get dark {
    final scheme = ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.primaryHover,
      surface: AppColors.surface,
      error: AppColors.error,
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
      dividerColor: AppColors.border,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primaryMuted,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppColors.border),
        ),
      ),
    );
  }
}
