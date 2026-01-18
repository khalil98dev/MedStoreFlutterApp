import 'package:flutter/material.dart';
import 'package:medstore_app/domain/entities/register.dart';
import '../../data/repository/repository.dart';
import '../../data/services/auth_service.dart';
import '../../domain/entities/user.dart';

class AuthController extends ChangeNotifier {
  final Repository _repository = Repository();
  final AuthService _authService = AuthService();

  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Login using existing repository
  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final user = await _repository.login(username, password);

    _isLoading = false;
    if (user != null) {
      _currentUser = user;
      notifyListeners();
      return true;
    }

    _errorMessage = 'Invalid credentials';
    notifyListeners();
    return false;
  }

  /// Register new student using AuthService
  Future<Map<String, dynamic>> registerStudent(RegisterModel model) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _authService.registerStudent(model);

    _isLoading = false;

    if (!result['success']) {
      _errorMessage = result['message'];
    }

    notifyListeners();
    return result;
  }

  /// Logout user
  void logout() {
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }

  /// Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
