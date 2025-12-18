import 'package:flutter/material.dart';
import '../core/app_config.dart';

/// Color palette for the app - loaded from AppConfig
class AppColors {
  // Brand Colors
  static const Color primary = AppConfig.primaryColor;
  static const Color secondary = AppConfig.secondaryColor;
  static const Color accent = AppConfig.accentColor;

  // Status Colors
  static const Color error = AppConfig.errorColor;
  static const Color success = AppConfig.successColor;
  static const Color warning = AppConfig.warningColor;

  // Light Theme
  static const Color lightBackground = AppConfig.lightBackground;
  static const Color lightSurface = AppConfig.lightSurface;
  static const Color lightTextPrimary = AppConfig.lightTextPrimary;
  static const Color lightTextSecondary = AppConfig.lightTextSecondary;
  static const Color lightDivider = AppConfig.lightDivider;

  // Dark Theme
  static const Color darkBackground = AppConfig.darkBackground;
  static const Color darkSurface = AppConfig.darkSurface;
  static const Color darkTextPrimary = AppConfig.darkTextPrimary;
  static const Color darkTextSecondary = AppConfig.darkTextSecondary;
  static const Color darkDivider = AppConfig.darkDivider;

  // Context-aware colors
  static Color getBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightBackground
        : darkBackground;
  }

  static Color getSurface(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightSurface
        : darkSurface;
  }

  static Color getTextPrimary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightTextPrimary
        : darkTextPrimary;
  }

  static Color getTextSecondary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightTextSecondary
        : darkTextSecondary;
  }

  static Color getDivider(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? lightDivider
        : darkDivider;
  }
}
