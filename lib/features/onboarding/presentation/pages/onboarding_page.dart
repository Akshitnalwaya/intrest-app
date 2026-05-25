import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/shared_pref.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/dimensions/app_dimensions.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';
import '../../../../locator.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Text(
                'Welcome to\nMoney Interest',
                style: AppTextStyles.headlineLarge.copyWith(
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: AppDimensions.paddingM),
              Text(
                'Your smart companion for tracking interest rates and growing your savings.',
                style: AppTextStyles.bodyLarge.copyWith(color: PrimaryText.s300),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final prefs = locator<SharedPreferences>();
                    await prefs.setBool(hasSeenOnboarding, true);
                    if (context.mounted) {
                      context.go(AppRoutes.auth);
                    }
                  },
                  child: const Text('Get Started'),
                ),
              ),
              const SizedBox(height: AppDimensions.paddingXL),
            ],
          ),
        ),
      ),
    );
  }
}
