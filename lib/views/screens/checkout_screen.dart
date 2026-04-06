import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/custom_button.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/order_viewmodel.dart';
import '../widgets/app_bar_widget.dart';
import '../../routes/app_routes.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _selectedPayment = 0; // 0 for Cash, 1 for Card
  final _addressController = TextEditingController(text: '123 Foodie Street, Burger City, NY 10001');

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartVM = context.watch<CartViewModel>();
    final orderVM = context.watch<OrderViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(
        title: AppStrings.checkout,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Delivery Address
            _buildSectionTitle(AppStrings.deliveryAddress),
            const SizedBox(height: AppSpacing.md),
            _buildAddressCard(),
            const SizedBox(height: AppSpacing.xxl),
            
            // Payment Method
            _buildSectionTitle(AppStrings.paymentMethod),
            const SizedBox(height: AppSpacing.md),
            _buildPaymentMethod(0, AppStrings.cashOnDelivery, Icons.money_rounded),
            const SizedBox(height: AppSpacing.md),
            _buildPaymentMethod(1, AppStrings.creditCard, Icons.credit_card_rounded),
            const SizedBox(height: AppSpacing.xxl),
            
            // Order Summary
            _buildSectionTitle(AppStrings.orderSummary),
            const SizedBox(height: AppSpacing.md),
            _buildSummaryCard(cartVM),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppSpacing.xl),
        color: Colors.white,
        child: CustomButton(
          text: AppStrings.placeOrder,
          isLoading: orderVM.isLoading,
          onPressed: () async {
            final success = await orderVM.placeOrder(
              items: cartVM.items.values.toList(),
              subtotal: cartVM.subtotal,
              deliveryFee: cartVM.deliveryFee,
              total: cartVM.total,
              deliveryAddress: _addressController.text,
            );
            if (success) {
              cartVM.clearCart();
              Navigator.pushNamedAndRemoveUntil(context, AppRoutes.orderSuccess, (route) => false);
            }
          },
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildAddressCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        boxShadow: AppColors.cardShadow,
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on_rounded, color: AppColors.primary, size: 24),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: TextField(
              controller: _addressController,
              decoration: const InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
              maxLines: 2,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          const Icon(Icons.edit_rounded, color: AppColors.textSecondary, size: 18),
        ],
      ),
    );
  }

  Widget _buildPaymentMethod(int index, String title, IconData icon) {
    bool isSelected = _selectedPayment == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = index),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
          boxShadow: AppColors.cardShadow,
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? AppColors.primary : AppColors.textLight),
            const SizedBox(width: AppSpacing.md),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
            const Spacer(),
            Icon(
              isSelected ? Icons.check_circle_rounded : Icons.radio_button_off_rounded,
              color: isSelected ? AppColors.primary : AppColors.textLight,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(CartViewModel cartVM) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        children: [
          _buildSummaryRow(AppStrings.subtotal, '\$${cartVM.subtotal.toStringAsFixed(2)}'),
          const SizedBox(height: AppSpacing.sm),
          _buildSummaryRow(AppStrings.deliveryFee, '\$${cartVM.deliveryFee.toStringAsFixed(2)}'),
          const Divider(height: AppSpacing.xxl),
          _buildSummaryRow(AppStrings.total, '\$${cartVM.total.toStringAsFixed(2)}', isTotal: true),
        ],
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
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
