import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../viewmodels/product_viewmodel.dart';
import '../widgets/category_card.dart';
import '../widgets/app_bar_widget.dart';
import '../../routes/app_routes.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = context.watch<ProductViewModel>().categories;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(
        title: 'All Categories',
        showBackButton: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(AppSpacing.md),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.85,
          crossAxisSpacing: AppSpacing.md,
          mainAxisSpacing: AppSpacing.md,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return CategoryCard(
            category: cat,
            onTap: () {
              Navigator.pushNamed(
                context, 
                AppRoutes.productList,
                arguments: cat,
              );
            },
          );
        },
      ),
    );
  }
}
