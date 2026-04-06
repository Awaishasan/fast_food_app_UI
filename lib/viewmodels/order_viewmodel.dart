import 'package:flutter/foundation.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';
import 'package:uuid/uuid.dart';

class OrderViewModel extends ChangeNotifier {
  final List<Order> _orders = [];
  bool _isLoading = false;

  List<Order> get orders => [..._orders].reversed.toList(); // Newest first
  
  bool get isLoading => _isLoading;

  Future<bool> placeOrder({
    required List<CartItem> items,
    required double subtotal,
    required double deliveryFee,
    required double total,
    required String deliveryAddress,
  }) async {
    if (items.isEmpty) return false;
    
    _isLoading = true;
    notifyListeners();
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    final newOrder = Order(
      id: "ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}",
      items: List.from(items), // Copy list
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      total: total,
      date: DateTime.now(),
      status: 'Pending',
      deliveryAddress: deliveryAddress,
    );
    
    _orders.add(newOrder);
    
    _isLoading = false;
    notifyListeners();
    return true;
  }
}
