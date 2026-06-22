import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/custom_button.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/order_viewmodel.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../widgets/app_bar_widget.dart';
import '../../routes/app_routes.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _selectedPayment = 0; // 0 for Cash, 1 for Card
  late TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    // Pre-fill address from user's saved profile
    final user = context.read<AuthViewModel>().currentUser;
    final savedAddress = user?.address ?? '';
    _addressController = TextEditingController(
      text: savedAddress.isNotEmpty ? savedAddress : '',
    );
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  String _formatPrice(double amount) {
    // Convert to PKR (approximate rate: 1 USD = 280 PKR)
    final pkr = amount * 280;
    return 'Rs ${pkr.toStringAsFixed(0)}';
  }

  @override
  Widget build(BuildContext context) {
    final cartVM = context.watch<CartViewModel>();
    final orderVM = context.watch<OrderViewModel>();
    final authVM = context.watch<AuthViewModel>();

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
            const SizedBox(height: 16),

            // Logged in user info badge
            if (authVM.currentUser != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.person, color: AppColors.primary, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Order for: ${authVM.currentUser!.name}',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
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
            if (_addressController.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Please enter a delivery address'),
                  backgroundColor: Colors.red,
                ),
              );
              return;
            }
            final error = await orderVM.placeOrder(
              authViewModel: authVM,
              items: cartVM.items.values.toList(),
              total: cartVM.total,
              deliveryAddress: _addressController.text.trim(),
              paymentMethod: _selectedPayment == 0 ? 'Cash on Delivery' : 'Credit/Debit Card',
            );
            if (mounted) {
              if (error == null) {
                cartVM.clearCart();
                Navigator.pushNamedAndRemoveUntil(
                    context, AppRoutes.orderSuccess, (route) => false);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(error), backgroundColor: Colors.red));
              }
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
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        boxShadow: AppColors.cardShadow,
        border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: const Icon(Icons.location_on_rounded, color: AppColors.primary, size: 24),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: TextField(
              controller: _addressController,
              decoration: const InputDecoration(
                hintText: 'Enter your delivery address...',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintStyle: TextStyle(color: AppColors.textLight),
              ),
              maxLines: 3,
              style: const TextStyle(fontSize: 14, color: AppColors.textPrimary),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 12),
            child: Icon(Icons.edit_rounded, color: AppColors.primary, size: 18),
          ),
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
          _buildSummaryRow(AppStrings.subtotal, _formatPrice(cartVM.subtotal)),
          const SizedBox(height: AppSpacing.sm),
          _buildSummaryRow(AppStrings.deliveryFee, _formatPrice(cartVM.deliveryFee)),
          const Divider(height: AppSpacing.xxl),
          _buildSummaryRow(AppStrings.total, _formatPrice(cartVM.total), isTotal: true),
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
            color: isTotal ? AppColors.primary : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
