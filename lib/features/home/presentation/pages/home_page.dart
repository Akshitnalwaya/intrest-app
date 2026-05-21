import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/dimensions/app_dimensions.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Money Interest',
          style: AppTextStyles.titleLarge.copyWith(color: AppColors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push(AppRoutes.profile),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dashboard',
                style: AppTextStyles.headlineSmall.copyWith(color: AppColors.white),
              ),
              const SizedBox(height: AppDimensions.paddingM),
              // TODO: Add feature widgets here
              const Center(
                child: Text(
                  'Your financial dashboard goes here.',
                  style: TextStyle(color: AppColors.k700),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add action
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
