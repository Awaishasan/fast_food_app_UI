import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../viewmodels/product_viewmodel.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/product_card.dart';
import '../../routes/app_routes.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favVM = context.watch<FavoriteViewModel>();
    final productVM = context.watch<ProductViewModel>();
    
    // Get full FoodModel for each favorite
    final favoriteFoods = favVM.favorites.map((fav) {
      try {
        return productVM.products.firstWhere((p) => p.id == fav.foodId);
      } catch (e) {
        return null;
      }
    }).where((p) => p != null).cast<dynamic>().toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(
        title: 'Favorites',
        showBackButton: true,
      ),
      body: favoriteFoods.isEmpty
          ? EmptyStateWidget(
              icon: Icons.favorite_border_rounded,
              title: 'No Favorites Yet',
              description: 'Find your favorite foods and add them here!',
              buttonText: 'Browse Menu',
              onButtonTap: () => Navigator.pushReplacementNamed(context, AppRoutes.mainLayout),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
              ),
              itemCount: favoriteFoods.length,
              itemBuilder: (context, index) {
                final product = favoriteFoods[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    Navigator.pushNamed(
                      context, 
                      AppRoutes.productDetail,
                      arguments: product,
                    );
                  },
                  onAdd: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${product.name} added to cart')),
                    );
                  },
                );
              },
            ),
    );
  }
}
