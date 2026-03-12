import 'package:agency_banking/di/base_di_impl.dart';
import 'package:agency_banking/features/auth/data/model/user_dto.dart';
import 'package:agency_banking/features/auth/domain/auth_repo.dart';
import 'package:flutter/material.dart';

class AuthUserVM extends ChangeNotifier {
  UserModel _user = UserModel.empty();
  bool _isLoading = false;

  UserModel get user => _user;
  bool get isLoading => _isLoading;

  Future<void> load() async {
    if (_isLoading) return;
    _setLoading(true);

    try {
      _user = await sl<AuthRepository>().getUserData();

      if (_user.isEmpty == true) {
        _user = UserModel.empty();
      }
    } catch (e) {
      _user = UserModel.empty();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> setUser(UserModel user) async {
    try {
      await sl<AuthRepository>().saveUserData(user);
      _user = user;

      notifyListeners();
    } catch (e) {
      notifyListeners();
    }
  }

  Future<void> clear() async {
    try {
      await sl<AuthRepository>().flushUserData();
      _user = UserModel.empty();

      notifyListeners();
    } catch (e) {
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await load();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
