import 'package:flutter/material.dart';
import '../core/app_config.dart';

/// Typography system for the app
class AppTypography {
  // Display Styles
  static TextStyle display1 = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeHuge,
    fontWeight: AppConfig.fontBold,
    height: 1.2,
  );

  static TextStyle display2 = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeTitle,
    fontWeight: AppConfig.fontBold,
    height: 1.2,
  );

  // Headline Styles
  static TextStyle headline1 = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeXXLarge,
    fontWeight: AppConfig.fontBold,
    height: 1.3,
  );

  static TextStyle headline2 = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeXLarge,
    fontWeight: AppConfig.fontSemiBold,
    height: 1.3,
  );

  static TextStyle headline3 = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeLarge,
    fontWeight: AppConfig.fontSemiBold,
    height: 1.4,
  );

  static TextStyle headline4 = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeRegular,
    fontWeight: AppConfig.fontSemiBold,
    height: 1.4,
  );

  static TextStyle headline5 = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeMedium,
    fontWeight: AppConfig.fontSemiBold,
    height: 1.4,
  );

  static TextStyle headline6 = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeSmall,
    fontWeight: AppConfig.fontSemiBold,
    height: 1.4,
  );

  // Body Styles
  static TextStyle bodyLarge = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeRegular,
    fontWeight: AppConfig.fontRegular,
    height: 1.5,
  );

  static TextStyle bodyMedium = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeMedium,
    fontWeight: AppConfig.fontRegular,
    height: 1.5,
  );

  static TextStyle bodySmall = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeSmall,
    fontWeight: AppConfig.fontRegular,
    height: 1.5,
  );

  // Button Style
  static TextStyle button = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeMedium,
    fontWeight: AppConfig.fontSemiBold,
    height: 1.2,
    letterSpacing: 0.5,
  );

  // Caption & Overline
  static TextStyle caption = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeXSmall,
    fontWeight: AppConfig.fontRegular,
    height: 1.3,
  );

  static TextStyle overline = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeXSmall,
    fontWeight: AppConfig.fontMedium,
    height: 1.3,
    letterSpacing: 1.2,
  );

  // Price Styles
  static TextStyle priceSmall = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeMedium,
    fontWeight: AppConfig.fontBold,
    color: AppConfig.primaryColor,
  );

  static TextStyle priceMedium = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeLarge,
    fontWeight: AppConfig.fontBold,
    color: AppConfig.primaryColor,
  );

  static TextStyle priceLarge = const TextStyle(
    fontFamily: AppConfig.fontFamily,
    fontSize: AppConfig.fontSizeXXLarge,
    fontWeight: AppConfig.fontBold,
    color: AppConfig.primaryColor,
  );
}
