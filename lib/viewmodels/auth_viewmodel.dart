import 'package:flutter/foundation.dart';
import 'dart:async';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  UserModel? _currentUser;
  bool _isLoading = false;
  final Completer<void> _authReadyCompleter = Completer<void>();

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  void updateCurrentUser(UserModel user) {
    _currentUser = user;
    notifyListeners();
  }

  /// Call this to wait until Firebase auth check is complete
  Future<void> waitForAuthReady() => _authReadyCompleter.future;

  AuthViewModel() {
    _checkAuthState();
  }

  Future<void> _checkAuthState() async {
    firebase_auth.User? firebaseUser = _authService.currentUser;
    if (firebaseUser != null) {
      _setLoading(true);
      _currentUser = await _authService.getUserData(firebaseUser.uid);
      _setLoading(false);
    }
    if (!_authReadyCompleter.isCompleted) {
      _authReadyCompleter.complete();
    }
  }

  Future<String?> login(String email, String password) async {
    _setLoading(true);
    try {
      _currentUser = await _authService.login(email, password);
      _setLoading(false);
      return null; // Null means success
    } catch (e) {
      _setLoading(false);
      return e.toString();
    }
  }

  Future<String?> signup(String name, String email, String password) async {
    _setLoading(true);
    try {
      _currentUser = await _authService.register(name, email, password);
      _setLoading(false);
      return null; // Null means success
    } catch (e) {
      _setLoading(false);
      return e.toString();
    }
  }

  Future<void> forgotPassword(String email) async {
    await _authService.forgotPassword(email);
  }

  Future<void> logout() async {
    await _authService.logout();
    _currentUser = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
