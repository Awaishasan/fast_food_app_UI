class FavoriteModel {
  final String id;
  final String userId;
  final String foodId;

  FavoriteModel({
    required this.id,
    required this.userId,
    required this.foodId,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json, String documentId) {
    return FavoriteModel(
      id: documentId,
      userId: json['userId'] ?? '',
      foodId: json['foodId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'foodId': foodId,
    };
  }

  FavoriteModel copyWith({
    String? id,
    String? userId,
    String? foodId,
  }) {
    return FavoriteModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      foodId: foodId ?? this.foodId,
    );
  }
}
