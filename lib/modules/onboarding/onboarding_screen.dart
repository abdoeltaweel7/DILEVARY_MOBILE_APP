import 'package:flutter/material.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/app_button.dart';
import '../../../routes/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Padding(
              padding: const EdgeInsets.all(AppConfig.spaceRegular),
              child: Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, AppRoutes.login);
                  },
                  child: const Text('Skip'),
                ),
              ),
            ),

            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: AppConfig.onboardingPages.length,
                itemBuilder: (context, index) {
                  final page = AppConfig.onboardingPages[index];
                  return Padding(
                    padding: const EdgeInsets.all(AppConfig.spaceLarge),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 250,
                          width: 250,
                          decoration: BoxDecoration(
                            color: AppConfig.primaryColor.withOpacity(0.1),
                            borderRadius:
                                BorderRadius.circular(AppConfig.radiusLarge),
                          ),
                          child: const Icon(
                            Icons.restaurant_menu,
                            size: 120,
                            color: AppConfig.primaryColor,
                          ),
                        ),
                        const SizedBox(height: AppConfig.spaceLarge * 2),
                        Text(
                          page['title']!,
                          style: const TextStyle(
                            fontSize: AppConfig.fontSizeXXLarge,
                            fontWeight: AppConfig.fontBold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppConfig.spaceRegular),
                        Text(
                          page['description']!,
                          style: TextStyle(
                            fontSize: AppConfig.fontSizeRegular,
                            color: Colors.grey[600],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Page indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                AppConfig.onboardingPages.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 32 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? AppConfig.primaryColor
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppConfig.spaceLarge),

            // Get Started button
            Padding(
              padding: const EdgeInsets.all(AppConfig.spaceLarge),
              child: AppButton(
                text: _currentPage == AppConfig.onboardingPages.length - 1
                    ? 'Get Started'
                    : 'Next',
                onPressed: () {
                  if (_currentPage == AppConfig.onboardingPages.length - 1) {
                    Navigator.pushReplacementNamed(context, AppRoutes.login);
                  } else {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                width: double.infinity,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
