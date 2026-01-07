import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/api_service.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  bool isLoading = false;
  bool isLoggedIn = false;
  String? token;

  Future<void> login(String email, String password) async {
    isLoading = true;
    notifyListeners();

    final result = await _api.login(email, password);

    if (result != null) {
      token = result;
      isLoggedIn = true;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', result);
      await prefs.setBool('isLoggedIn', true);
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> register({
    required String email,
    required String username, // backend tim bisa pakai
    required String password,
  }) async {
    isLoading = true;
    notifyListeners();

    await _api.register(
      email: email,
      password: password,
    );

    isLoading = false;
    notifyListeners();
  }

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token');
    isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    isLoggedIn = false;
    token = null;
    notifyListeners();
  }
}
