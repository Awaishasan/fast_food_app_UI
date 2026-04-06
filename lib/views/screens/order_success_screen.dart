import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/custom_button.dart';
import '../../routes/app_routes.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxxl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              // Success Animation / Icon
              Container(
                padding: const EdgeInsets.all(AppSpacing.xxxl),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  size: 100,
                  color: AppColors.success,
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),
              
              // Success Message
              const Text(
                AppStrings.orderPlaced,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              const Text(
                AppStrings.orderPlacedDesc,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              
              // Buttons
              CustomButton(
                text: AppStrings.trackOrder,
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.orderHistory);
                },
              ),
              const SizedBox(height: AppSpacing.md),
              CustomButton(
                text: AppStrings.backToHome,
                isOutlined: true,
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRoutes.mainLayout);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
