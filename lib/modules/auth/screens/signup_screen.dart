import 'package:flutter/material.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/app_button.dart';
import '../../../routes/app_routes.dart';

/// Signup Screen - Similar structure to Login
/// TODO: Implement full signup logic
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppConfig.spaceLarge),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Signup Screen',
                style: TextStyle(
                  fontSize: AppConfig.fontSizeTitle,
                  fontWeight: AppConfig.fontBold,
                ),
              ),
              const SizedBox(height: AppConfig.spaceLarge),
              AppButton(
                text: 'Go to Login',
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.login);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
