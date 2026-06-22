import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../viewmodels/order_viewmodel.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/empty_state_widget.dart';
import '../../routes/app_routes.dart';
import 'package:intl/intl.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderVM = context.watch<OrderViewModel>();
    final orders = orderVM.orders;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(
        title: AppStrings.orderHistory,
        showBackButton: true,
      ),
      body: orders.isEmpty
          ? EmptyStateWidget(
              icon: Icons.history_rounded,
              title: 'No Orders Yet',
              description: 'You haven\'t placed any orders yet. Let\'s get some food!',
              buttonText: 'Order Now',
              onButtonTap: () => Navigator.pushReplacementNamed(context, AppRoutes.mainLayout),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    boxShadow: AppColors.cardShadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            order.orderId,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          _buildStatusBadge(order.status),
                        ],
                      ),
                      const Divider(height: AppSpacing.xxl),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${order.items.length} items',
                                style: const TextStyle(color: AppColors.textSecondary),
                              ),
                              Text(
                                DateFormat('dd MMM yyyy, hh:mm a').format(order.createdAt),
                                style: const TextStyle(color: AppColors.textLight, fontSize: 12),
                              ),
                            ],
                          ),
                          Text(
                            'Rs ${(order.totalPrice * 280).toStringAsFixed(0)}',
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    switch (status.toLowerCase()) {
      case 'pending':
        color = AppColors.warning;
        break;
      case 'preparing':
        color = AppColors.primary;
        break;
      case 'on the way':
        color = Colors.blue;
        break;
      case 'delivered':
        color = AppColors.success;
        break;
      default:
        color = AppColors.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
