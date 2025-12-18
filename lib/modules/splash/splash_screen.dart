import 'package:flutter/material.dart';
import '../../../core/app_config.dart';
import '../../../routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConfig.primaryColor,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppConfig.radiusLarge),
                  ),
                  child: const Icon(
                    Icons.restaurant,
                    size: 60,
                    color: AppConfig.primaryColor,
                  ),
                ),
                const SizedBox(height: AppConfig.spaceLarge),
                const Text(
                  AppConfig.restaurantName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: AppConfig.fontSizeTitle,
                    fontWeight: AppConfig.fontBold,
                    fontFamily: AppConfig.fontFamily,
                  ),
                ),
                const SizedBox(height: AppConfig.spaceSmall),
                Text(
                  AppConfig.restaurantTagline,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: AppConfig.fontSizeMedium,
                    fontFamily: AppConfig.fontFamily,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
