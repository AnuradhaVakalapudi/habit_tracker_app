import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;
  static SharedPreferences? prefs;
  AuthProvider();
  static Future initt() async {
    prefs = await SharedPreferences.getInstance();
  }

  Future<bool> isUserLoggedIn() async {
    bool status = prefs?.getBool('isLoggedIn') ?? false;
    return status;
  }

  Future<bool> login(String username, String password) async {
    isLoading = true;
    notifyListeners();
    final loginUri = Uri.parse('https://dummyjson.com/auth/login');
    try {
      final loginResponse = await http.post(
        loginUri,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"username": username, "password": password}),
      );
      if (loginResponse.statusCode == 200) {
        final loginData = jsonDecode(loginResponse.body);
        final token = loginData['accessToken'];
        if (token != null) {
          await saveUserId(token);
          isLoading = false;
          notifyListeners();
          return true;
        }
      }
      prefs?.setBool('isLoggedIn', false);
      isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<void> saveUserId(String token) async {
    prefs?.setString('accessToken', token);
    prefs?.setBool('isLoggedIn', true);
    notifyListeners();
  }

  Future<void> logout() async {
    await prefs?.remove('accessToken');
    prefs?.setBool('isLoggedIn', false);
    isLoading = false;
    notifyListeners();
  }
}
