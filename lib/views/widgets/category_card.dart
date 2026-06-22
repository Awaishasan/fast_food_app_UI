import 'package:flutter/material.dart';
import '../../models/category_model.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 80,
        margin: const EdgeInsets.only(right: AppSpacing.md),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          boxShadow: isSelected ? AppColors.orangeShadow : AppColors.cardShadow,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(category.iconPath.startsWith('http') ? 0 : AppSpacing.sm),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withOpacity(0.2) : AppColors.background,
                shape: BoxShape.circle,
                image: category.iconPath.startsWith('http')
                    ? DecorationImage(
                        image: NetworkImage(category.iconPath),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              width: 40,
              height: 40,
              alignment: Alignment.center,
              child: category.iconPath.startsWith('http')
                  ? null
                  : Text(
                      category.iconPath,
                      style: const TextStyle(fontSize: 24),
                    ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              category.name,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
