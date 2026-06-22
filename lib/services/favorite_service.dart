import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/favorite_model.dart';

class FavoriteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addFavorite(String userId, String foodId) async {
    try {
      final docRef = _firestore.collection('favorites').doc('${userId}_$foodId');
      final favorite = FavoriteModel(id: docRef.id, userId: userId, foodId: foodId);
      await docRef.set(favorite.toJson());
    } catch (e) {
      rethrow;
    }
  }

  Future<void> removeFavorite(String userId, String foodId) async {
    try {
      await _firestore.collection('favorites').doc('${userId}_$foodId').delete();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<FavoriteModel>> getUserFavorites(String userId) async {
    try {
      final snapshot = await _firestore
          .collection('favorites')
          .where('userId', isEqualTo: userId)
          .get();

      return snapshot.docs.map((doc) => FavoriteModel.fromJson(doc.data(), doc.id)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
