class FoodModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String image;
  final double rating;
  final String deliveryTime;
  final bool isPopular;

  FoodModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
    required this.rating,
    required this.deliveryTime,
    this.isPopular = false,
  });

  factory FoodModel.fromJson(Map<String, dynamic> json, String id) {
    return FoodModel(
      id: id,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      deliveryTime: json['deliveryTime'] ?? '',
      isPopular: json['isPopular'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'image': image,
      'rating': rating,
      'deliveryTime': deliveryTime,
      'isPopular': isPopular,
    };
  }

  FoodModel copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    String? image,
    double? rating,
    String? deliveryTime,
    bool? isPopular,
  }) {
    return FoodModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      image: image ?? this.image,
      rating: rating ?? this.rating,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      isPopular: isPopular ?? this.isPopular,
    );
  }
}
