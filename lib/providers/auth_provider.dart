import 'package:flutter/foundation.dart';

import '../models/app_user.dart';
import '../services/database_service.dart';

class AuthProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;

  AppUser? _user;
  bool _loading = false;
  String? _error;

  AppUser? get user => _user;
  bool get isLoading => _loading;
  String? get error => _error;
  bool get isLoggedIn => _user != null;

  Future<bool> login(String email, String password) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final result = await _db.login(email.trim(), password);
      if (result == null) {
        _error = 'Email atau password salah';
      } else {
        _user = result;
      }
    } catch (e) {
      _error = 'Terjadi kesalahan: $e';
    }
    _loading = false;
    notifyListeners();
    return _user != null;
  }

  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      if (await _db.emailExists(email.trim())) {
        _error = 'Email sudah terdaftar';
      } else {
        _user = await _db.registerCustomer(
          name: name.trim(),
          email: email.trim(),
          phone: phone.trim(),
          password: password,
        );
      }
    } catch (e) {
      _error = 'Terjadi kesalahan: $e';
    }
    _loading = false;
    notifyListeners();
    return _user != null;
  }

  void logout() {
    _user = null;
    _error = null;
    notifyListeners();
  }
}
