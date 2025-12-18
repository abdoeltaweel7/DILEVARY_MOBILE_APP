import 'package:flutter/material.dart';

/// 🔥 CENTRAL CONFIGURATION FILE
/// Change all branding here to reskin the app for a new restaurant
class AppConfig {
  // ========== RESTAURANT IDENTITY ==========
  static const String restaurantName = 'Delicious Bites';
  static const String restaurantTagline = 'Authentic flavors, delivered fresh';
  static const String restaurantLogoPath = 'assets/images/logo.png';
  static const String restaurantHeroImage = 'assets/images/restaurant_hero.jpg';
  static const String restaurantDescription =
      'Experience the finest cuisine with fresh ingredients and expert chefs. We deliver happiness to your doorstep.';

  // ========== CONTACT INFO ==========
  static const String contactPhone = '+1 (555) 123-4567';
  static const String contactEmail = 'info@deliciousbites.com';
  static const String address = '123 Main Street, Food District, NY 10001';

  // ========== BUSINESS SETTINGS ==========
  static const double deliveryFee = 2.99;
  static const double minimumOrderAmount = 10.00;
  static const double taxRate = 0.08; // 8%
  static const String currency = '\$';
  static const String workingHoursStart = '10:00 AM';
  static const String workingHoursEnd = '11:00 PM';
  static const int estimatedDeliveryTime = 30; // minutes

  // ========== APP VERSION ==========
  static const String appVersion = '1.0.0';
  static const String buildNumber = '1';

  // ========== BRAND COLORS ==========
  static const Color primaryColor = Color(0xFFFF6B35); // Vibrant orange
  static const Color secondaryColor = Color(0xFFF7931E); // Lighter orange
  static const Color accentColor = Color(0xFF4ECDC4); // Teal accent
  static const Color errorColor = Color(0xFFE63946);
  static const Color successColor = Color(0xFF06D6A0);
  static const Color warningColor = Color(0xFFFFC300);

  // Light Theme Colors
  static const Color lightBackground = Color(0xFFFAFAFA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightTextPrimary = Color(0xFF1A1A1A);
  static const Color lightTextSecondary = Color(0xFF6B6B6B);
  static const Color lightDivider = Color(0xFFE0E0E0);

  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB0B0B0);
  static const Color darkDivider = Color(0xFF2C2C2C);

  // ========== TYPOGRAPHY ==========
  static const String fontFamily = 'Poppins';
  static const String fontFamilyArabic = 'Cairo';

  // Font Weights
  static const FontWeight fontLight = FontWeight.w300;
  static const FontWeight fontRegular = FontWeight.w400;
  static const FontWeight fontMedium = FontWeight.w500;
  static const FontWeight fontSemiBold = FontWeight.w600;
  static const FontWeight fontBold = FontWeight.w700;

  // Font Sizes
  static const double fontSizeXSmall = 10.0;
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeRegular = 16.0;
  static const double fontSizeLarge = 18.0;
  static const double fontSizeXLarge = 20.0;
  static const double fontSizeXXLarge = 24.0;
  static const double fontSizeTitle = 28.0;
  static const double fontSizeHuge = 32.0;

  // ========== SPACING ==========
  static const double spaceXSmall = 4.0;
  static const double spaceSmall = 8.0;
  static const double spaceMedium = 12.0;
  static const double spaceRegular = 16.0;
  static const double spaceLarge = 24.0;
  static const double spaceXLarge = 32.0;
  static const double spaceXXLarge = 48.0;

  // ========== BORDER RADIUS ==========
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 20.0;
  static const double radiusCircular = 999.0;

  // ========== ELEVATION & SHADOWS ==========
  static const double elevationLow = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationHigh = 8.0;

  // ========== ANIMATION DURATIONS ==========
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // ========== ONBOARDING CONTENT ==========
  static const List<Map<String, String>> onboardingPages = [
    {
      'image': 'assets/images/onboarding_1.png',
      'title': 'Browse Delicious Menu',
      'description':
          'Explore our wide variety of fresh, delicious meals prepared with love',
    },
    {
      'image': 'assets/images/onboarding_2.png',
      'title': 'Fast Delivery',
      'description':
          'Get your favorite food delivered hot and fresh to your doorstep',
    },
    {
      'image': 'assets/images/onboarding_3.png',
      'title': 'Track Your Order',
      'description':
          'Real-time tracking so you know exactly when your food will arrive',
    },
  ];

  // ========== FEATURE FLAGS ==========
  static const bool enableGoogleSignIn = true;
  static const bool enableAppleSignIn = false;
  static const bool enablePhoneAuth = true;
  static const bool enablePromoCodes = true;
  static const bool enableRealTimeTracking = true;
  static const bool enableReviews = true;
  static const bool enableFavorites = true;
}
