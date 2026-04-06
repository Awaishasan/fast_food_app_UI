import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../widgets/app_bar_widget.dart';
import '../../routes/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthViewModel>().currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(
        title: AppStrings.profile,
        showBackButton: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          children: [
            // User Profile Section
            Container(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                boxShadow: AppColors.cardShadow,
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(user?.profileImageUrl ?? 'https://via.placeholder.com/150'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    user?.name ?? 'John Doe',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    user?.email ?? 'john.doe@example.com',
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            
            // Menu Items
            _buildProfileMenu(
              icon: Icons.history_rounded,
              title: AppStrings.orderHistory,
              onTap: () => Navigator.pushNamed(context, AppRoutes.orderHistory),
            ),
            const SizedBox(height: AppSpacing.md),
            _buildProfileMenu(
              icon: Icons.location_on_rounded,
              title: 'My Addresses',
              onTap: () {},
            ),
            const SizedBox(height: AppSpacing.md),
            _buildProfileMenu(
              icon: Icons.payment_rounded,
              title: 'Payment Methods',
              onTap: () {},
            ),
            const SizedBox(height: AppSpacing.md),
            _buildProfileMenu(
              icon: Icons.settings_rounded,
              title: 'Settings',
              onTap: () {},
            ),
            const SizedBox(height: AppSpacing.xxxl),
            
            // Logout
            _buildProfileMenu(
              icon: Icons.logout_rounded,
              title: AppStrings.logout,
              color: AppColors.error,
              onTap: () {
                context.read<AuthViewModel>().logout();
                Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileMenu({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color color = AppColors.textPrimary,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.lg),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          boxShadow: AppColors.cardShadow,
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: AppSpacing.xl),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const Spacer(),
            Icon(Icons.arrow_forward_ios_rounded, color: color.withOpacity(0.3), size: 16),
          ],
        ),
      ),
    );
  }
}
