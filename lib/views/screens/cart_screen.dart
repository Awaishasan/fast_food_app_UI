import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../widgets/cart_item_tile.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/app_bar_widget.dart';
import '../../routes/app_routes.dart';

String _formatPKR(double amount) {
  final pkr = amount * 280;
  return 'Rs ${pkr.toStringAsFixed(0)}';
}

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartVM = context.watch<CartViewModel>();
    final items = cartVM.items.values.toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(
        title: AppStrings.myCart,
        showBackButton: false,
      ),
      body: items.isEmpty
          ? EmptyStateWidget(
              icon: Icons.shopping_cart_outlined,
              title: AppStrings.cartEmpty,
              description: AppStrings.cartEmptyDesc,
              buttonText: 'OrderModel Now',
              onButtonTap: () => Navigator.pushReplacementNamed(context, AppRoutes.mainLayout),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return CartItemTile(
                        cartItem: item,
                        onAdd: () => cartVM.addItem(item.product),
                        onRemove: () => cartVM.updateQuantity(item.product.id, item.quantity - 1),
                        onQuantityUpdate: () {}, // Handled by add/remove
                      );
                    },
                  ),
                ),
                _buildOrderSummary(context, cartVM),
              ],
            ),
    );
  }

  Widget _buildOrderSummary(BuildContext context, CartViewModel cartVM) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppSpacing.radiusXxl),
          topRight: Radius.circular(AppSpacing.radiusXxl),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5))
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
                _buildSummaryRow(AppStrings.subtotal, _formatPKR(cartVM.subtotal)),
            const SizedBox(height: AppSpacing.sm),
            _buildSummaryRow(AppStrings.deliveryFee, _formatPKR(cartVM.deliveryFee)),
            const Divider(height: AppSpacing.xxl),
            _buildSummaryRow(
              AppStrings.total,
              _formatPKR(cartVM.total),
              isTotal: true,
            ),
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.checkout),
                child: const Text(AppStrings.proceedToCheckout),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            color: isTotal ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
