import 'food_model.dart';

class CartItemModel {
  final String id;
  final FoodModel product;
  final int quantity;

  CartItemModel({
    required this.id,
    required this.product,
    this.quantity = 1,
  });

  double get totalPrice => product.price * quantity;

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] ?? '',
      product: FoodModel.fromJson(json['product'] ?? {}, json['product']['id'] ?? ''),
      quantity: json['quantity'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product': product.toJson()..['id'] = product.id,
      'quantity': quantity,
    };
  }

  CartItemModel copyWith({
    String? id,
    FoodModel? product,
    int? quantity,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}
