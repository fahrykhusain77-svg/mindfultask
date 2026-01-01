// lib/providers/user_provider.dart
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../db/db_helper.dart';

class UserProvider extends ChangeNotifier {
  User? _user;

  // Getter user untuk kebutuhan UI
  User? get user => _user;

  // Getter userId untuk relasi Todo → User
  int get userId => _user?.id ?? 0;

  // LOGIN ke SQLite
  Future<bool> login(String username, String password) async {
    final result = await DBHelper.instance.loginUser(username, password);

    if (result != null) {
      _user = result;
      notifyListeners();
      return true;
    }
    return false;
  }

  // REGISTER user baru
  Future<bool> register(String username, String password) async {
    try {
      // cek dulu ada atau tidak
      final existing = await DBHelper.instance.getUserByUsername(username);
      if (existing != null) {
        return false; // sudah ada
      }

      final newUser = User(username: username, password: password);
      final insertedId = await DBHelper.instance.insertUser(newUser);

      if (insertedId > 0) {
        _user = User(id: insertedId, username: username, password: password);
        notifyListeners();
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  // Set user manual
  void setUser(User user) {
    _user = user;
    notifyListeners();
  }

  // Update profile (UI only here)
  void updateProfile(String newUsername, String newPassword) {
    if (_user != null) {
      _user!.username = newUsername;
      _user!.password = newPassword;
      notifyListeners();
    }
  }

  // Logout
  Future<void> logout() async {
    _user = null;
    notifyListeners();
  }
}
