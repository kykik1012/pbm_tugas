import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  
  user_model? _user;
  bool _isLoading = false;
  String _errorMessage = '';

  user_model? get user => _user;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<bool> login(String nim, String password) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners(); 

    try {
      
      final result = await _authService.login(nim, password);
      
      if (result != null) {
        _user = result; 
        _isLoading = false;
        notifyListeners(); 
        return true;
      } else {
        _errorMessage = 'Gagal login. Periksa kembali NIM dan Password Anda.';
        _isLoading = false;
        notifyListeners(); 
        return false;
      }
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan sistem.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  Future<void> logout() async {
    await _authService.logout();
    _user = null; 
    notifyListeners(); 
  }
}