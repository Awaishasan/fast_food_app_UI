class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final double rating;
  final int reviews;
  final String categoryId;
  final bool isFeatured;
  final bool isPopular;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    required this.categoryId,
    this.isFeatured = false,
    this.isPopular = false,
  });
}
