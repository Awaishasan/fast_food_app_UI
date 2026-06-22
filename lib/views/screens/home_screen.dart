import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../viewmodels/product_viewmodel.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import '../widgets/food_banner_carousel.dart';
import '../widgets/app_bar_widget.dart';
import '../../routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBarWidget(
        leadingWidth: 200, // Give more space for the location
        leading: Padding(
          padding: const EdgeInsets.only(left: AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                AppStrings.deliverTo,
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.2),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Flexible(
                    child: Text(
                      'Home, NY 10001',
                      style: TextStyle(
                        fontSize: 14, 
                        fontWeight: FontWeight.bold, 
                        color: AppColors.textPrimary,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.primary),
                ],
              ),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(
                context.watch<AuthViewModel>().currentUser?.photoUrl != null && 
                context.watch<AuthViewModel>().currentUser!.photoUrl.isNotEmpty ?
                context.watch<AuthViewModel>().currentUser!.photoUrl :
                'https://via.placeholder.com/150',
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  boxShadow: AppColors.cardShadow,
                ),
                child: TextField(
                  onChanged: (v) => context.read<ProductViewModel>().search(v),
                  decoration: const InputDecoration(
                    hintText: AppStrings.searchHint,
                    prefixIcon: Icon(Icons.search, color: AppColors.textLight),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            
            // Food Banners
            FoodBannerCarousel(
              images: context.watch<ProductViewModel>().banners,
            ),
            const SizedBox(height: AppSpacing.xxl),
            
            // Categories Header
            _buildSectionHeader(
              title: AppStrings.categories,
              onSeeAll: () => Navigator.pushNamed(context, AppRoutes.category),
            ),
            const SizedBox(height: AppSpacing.md),
            
            // Categories List
            SizedBox(
              height: 100,
              child: Consumer<ProductViewModel>(
                builder: (context, vm, _) {
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    scrollDirection: Axis.horizontal,
                    itemCount: vm.categories.length,
                    itemBuilder: (context, index) {
                      final cat = vm.categories[index];
                      return CategoryCard(
                        category: cat,
                        isSelected: vm.selectedCategory == cat.id,
                        onTap: () => vm.selectCategory(cat.id),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            
            // Popular Items Header
            _buildSectionHeader(
              title: AppStrings.popularItems,
              onSeeAll: () {
                // Should navigate to product list with "popular" filter
              },
            ),
            const SizedBox(height: AppSpacing.md),
            
            // Popular Items Grid
            Consumer<ProductViewModel>(
              builder: (context, vm, _) {
                final popular = vm.popularProducts;
                return GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: AppSpacing.md,
                    mainAxisSpacing: AppSpacing.md,
                  ),
                  itemCount: popular.length,
                  itemBuilder: (context, index) {
                    final product = popular[index];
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
                        // context.read<CartViewModel>().addItem(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${product.name} added to cart')),
                        );
                      },
                    );
                  },
                );
              },
            ),
            const SizedBox(height: AppSpacing.xxl),
            // Recommended Items Header
            _buildSectionHeader(
              title: 'Recommended',
              onSeeAll: () {},
            ),
            const SizedBox(height: AppSpacing.md),
            
            // Recommended Items Grid
            Consumer<ProductViewModel>(
              builder: (context, vm, _) {
                final recommended = vm.recommendedProducts;
                return GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: AppSpacing.md,
                    mainAxisSpacing: AppSpacing.md,
                  ),
                  itemCount: recommended.length,
                  itemBuilder: (context, index) {
                    final product = recommended[index];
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
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({required String title, required VoidCallback onSeeAll}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          TextButton(
            onPressed: onSeeAll,
            child: const Text(
              AppStrings.seeAll,
              style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
