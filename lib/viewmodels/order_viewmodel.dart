import 'package:flutter/foundation.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';
import '../services/order_service.dart';
import 'auth_viewmodel.dart';
import 'package:uuid/uuid.dart';

class OrderViewModel extends ChangeNotifier {
  final OrderService _orderService = OrderService();
  List<OrderModel> _orders = [];
  bool _isLoading = false;

  List<OrderModel> get orders => _orders;
  bool get isLoading => _isLoading;

  Future<void> fetchUserOrders(AuthViewModel authViewModel) async {
    final user = authViewModel.currentUser;
    if (user == null) return;

    _isLoading = true;
    notifyListeners();
    try {
      _orders = await _orderService.getUserOrders(user.uid);
    } catch (e) {
      // Handle error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> placeOrder({
    required AuthViewModel authViewModel,
    required List<CartItemModel> items,
    required double total,
    required String deliveryAddress,
    String paymentMethod = 'Cash on Delivery',
  }) async {
    final user = authViewModel.currentUser;
    if (user == null) return 'User not logged in';
    if (items.isEmpty) return 'Cart is empty';
    
    _isLoading = true;
    notifyListeners();
    
    try {
      final orderId = 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}';
      final newOrder = OrderModel(
        orderId: orderId,
        userId: user.uid,
        items: items,
        totalPrice: total,
        deliveryAddress: deliveryAddress,
        status: 'Pending',
        createdAt: DateTime.now(),
      );
      
      await _orderService.placeOrder(newOrder);
      
      _orders.insert(0, newOrder);
      
      _isLoading = false;
      notifyListeners();
      return null;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return e.toString();
    }
  }
}
