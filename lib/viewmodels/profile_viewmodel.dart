import 'dart:io';
import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/profile_service.dart';
import '../services/storage_service.dart';
import 'auth_viewmodel.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileService _profileService = ProfileService();
  final StorageService _storageService = StorageService();
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<String?> updateProfile(AuthViewModel authViewModel, String name, String phone, String address) async {
    final currentUser = authViewModel.currentUser;
    if (currentUser == null) return 'User not logged in';

    _setLoading(true);
    try {
      final updatedUser = currentUser.copyWith(
        name: name,
        phone: phone,
        address: address,
      );
      
      await _profileService.updateProfile(updatedUser);
      authViewModel.updateCurrentUser(updatedUser);
      
      _setLoading(false);
      return null;
    } catch (e) {
      _setLoading(false);
      return e.toString();
    }
  }

  Future<String?> uploadProfileImage(AuthViewModel authViewModel, File imageFile) async {
    final currentUser = authViewModel.currentUser;
    if (currentUser == null) return 'User not logged in';

    _setLoading(true);
    try {
      final downloadUrl = await _storageService.uploadProfileImage(currentUser.uid, imageFile);
      await _profileService.updateProfilePicture(currentUser.uid, downloadUrl);
      
      final updatedUser = currentUser.copyWith(photoUrl: downloadUrl);
      authViewModel.updateCurrentUser(updatedUser);

      _setLoading(false);
      return null;
    } catch (e) {
      _setLoading(false);
      return e.toString();
    }
  }
}
