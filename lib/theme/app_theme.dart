import 'package:flutter/material.dart';
import '../core/app_config.dart';
import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: AppConfig.primaryColor,
        secondary: AppConfig.secondaryColor,
        tertiary: AppConfig.accentColor,
        error: AppConfig.errorColor,
        surface: AppConfig.lightSurface,
      ),
      scaffoldBackgroundColor: AppConfig.lightBackground,
      fontFamily: AppConfig.fontFamily,

      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppConfig.lightSurface,
        foregroundColor: AppConfig.lightTextPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.headline6.copyWith(
          color: AppConfig.lightTextPrimary,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: AppConfig.lightSurface,
        elevation: AppConfig.elevationLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
        ),
      ),

      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConfig.primaryColor,
          foregroundColor: Colors.white,
          elevation: AppConfig.elevationLow,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConfig.spaceLarge,
            vertical: AppConfig.spaceRegular,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          ),
          textStyle: AppTypography.button,
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppConfig.lightSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConfig.spaceRegular,
          vertical: AppConfig.spaceRegular,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          borderSide: const BorderSide(color: AppConfig.lightDivider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          borderSide: const BorderSide(color: AppConfig.lightDivider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          borderSide: const BorderSide(color: AppConfig.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          borderSide: const BorderSide(color: AppConfig.errorColor),
        ),
        hintStyle: AppTypography.bodyMedium.copyWith(
          color: AppConfig.lightTextSecondary,
        ),
      ),

      // Icon Theme
      iconTheme: const IconThemeData(
        color: AppConfig.lightTextPrimary,
        size: 24,
      ),

      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: AppConfig.lightDivider,
        thickness: 1,
        space: 1,
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: AppConfig.lightSurface,
        selectedColor: AppConfig.primaryColor.withOpacity(0.1),
        labelStyle: AppTypography.bodySmall,
        padding: const EdgeInsets.symmetric(
          horizontal: AppConfig.spaceMedium,
          vertical: AppConfig.spaceSmall,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusCircular),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppConfig.primaryColor,
        secondary: AppConfig.secondaryColor,
        tertiary: AppConfig.accentColor,
        error: AppConfig.errorColor,
        surface: AppConfig.darkSurface,
      ),
      scaffoldBackgroundColor: AppConfig.darkBackground,
      fontFamily: AppConfig.fontFamily,

      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppConfig.darkSurface,
        foregroundColor: AppConfig.darkTextPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.headline6.copyWith(
          color: AppConfig.darkTextPrimary,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: AppConfig.darkSurface,
        elevation: AppConfig.elevationLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
        ),
      ),

      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConfig.primaryColor,
          foregroundColor: Colors.white,
          elevation: AppConfig.elevationLow,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConfig.spaceLarge,
            vertical: AppConfig.spaceRegular,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          ),
          textStyle: AppTypography.button,
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppConfig.darkSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConfig.spaceRegular,
          vertical: AppConfig.spaceRegular,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          borderSide: const BorderSide(color: AppConfig.darkDivider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          borderSide: const BorderSide(color: AppConfig.darkDivider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          borderSide: const BorderSide(color: AppConfig.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          borderSide: const BorderSide(color: AppConfig.errorColor),
        ),
        hintStyle: AppTypography.bodyMedium.copyWith(
          color: AppConfig.darkTextSecondary,
        ),
      ),

      // Icon Theme
      iconTheme: const IconThemeData(
        color: AppConfig.darkTextPrimary,
        size: 24,
      ),

      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: AppConfig.darkDivider,
        thickness: 1,
        space: 1,
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: AppConfig.darkSurface,
        selectedColor: AppConfig.primaryColor.withOpacity(0.2),
        labelStyle: AppTypography.bodySmall.copyWith(
          color: AppConfig.darkTextPrimary,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppConfig.spaceMedium,
          vertical: AppConfig.spaceSmall,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusCircular),
        ),
      ),
    );
  }
}
