import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/mock_data_service.dart';

class AuthViewModel extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));
    
    // Accept any login for mock
    _currentUser = MockDataService.currentUser;
    
    _setLoading(false);
    return true;
  }

  Future<bool> signup(String name, String email, String password) async {
    _setLoading(true);
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));
    
    _currentUser = User(
      id: 'new_id',
      name: name,
      email: email,
      profileImageUrl: 'https://via.placeholder.com/150',
    );
    
    _setLoading(false);
    return true;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
