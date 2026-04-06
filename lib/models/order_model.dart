import 'cart_item_model.dart';

class Order {
  final String id;
  final List<CartItem> items;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final DateTime date;
  final String status; // Pending, Preparing, On the Way, Delivered, Cancelled
  final String deliveryAddress;

  Order({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.date,
    required this.status,
    required this.deliveryAddress,
  });
}
