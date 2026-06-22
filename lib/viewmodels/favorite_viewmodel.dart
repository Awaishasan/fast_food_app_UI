import 'package:flutter/foundation.dart';
import '../models/favorite_model.dart';
import '../services/favorite_service.dart';
import 'auth_viewmodel.dart';

class FavoriteViewModel extends ChangeNotifier {
  final FavoriteService _favoriteService = FavoriteService();
  List<FavoriteModel> _favorites = [];
  bool _isLoading = false;

  List<FavoriteModel> get favorites => _favorites;
  bool get isLoading => _isLoading;

  Future<void> fetchFavorites(AuthViewModel authViewModel) async {
    final user = authViewModel.currentUser;
    if (user == null) return;

    _isLoading = true;
    notifyListeners();
    try {
      _favorites = await _favoriteService.getUserFavorites(user.uid);
    } catch (e) {
      // Handle error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  bool isFavorite(String foodId) {
    return _favorites.any((f) => f.foodId == foodId);
  }

  Future<void> toggleFavorite(AuthViewModel authViewModel, String foodId) async {
    final user = authViewModel.currentUser;
    if (user == null) return;

    final isFav = isFavorite(foodId);
    
    // Optimistic update
    if (isFav) {
      _favorites.removeWhere((f) => f.foodId == foodId);
    } else {
      _favorites.add(FavoriteModel(id: '${user.uid}_$foodId', userId: user.uid, foodId: foodId));
    }
    notifyListeners();

    try {
      if (isFav) {
        await _favoriteService.removeFavorite(user.uid, foodId);
      } else {
        await _favoriteService.addFavorite(user.uid, foodId);
      }
    } catch (e) {
      // Revert optimistic update on error
      await fetchFavorites(authViewModel);
    }
  }
}
