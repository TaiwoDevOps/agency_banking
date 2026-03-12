import 'dart:async';

import 'package:agency_banking/core/data/cache/cache.dart';
import 'package:agency_banking/features/auth/data/model/user_dto.dart';

class CacheKeys {
  static const user = 'user';
}

abstract class IAuthLocalDataSource {
  Future<void> saveUserData(UserModel pref);
  FutureOr<UserModel> getUserData();
  Future<void> flushUserData();
}

class AuthLocalDataSource implements IAuthLocalDataSource {
  AuthLocalDataSource(ILocalCache secureLocalCache)
    : _secureLocalCache = secureLocalCache;
  final ILocalCache _secureLocalCache;

  @override
  Future<void> flushUserData() async {
    await _secureLocalCache.remove(CacheKeys.user);
  }

  @override
  FutureOr<UserModel> getUserData() async {
    final pref = await _secureLocalCache.get<String>(CacheKeys.user);
    if (pref == null) return UserModel.empty();
    final userData = UserModel.fromJson(pref);
    return userData;
  }

  @override
  Future<void> saveUserData(UserModel pref) async {
    unawaited(_secureLocalCache.put(CacheKeys.user, pref.toJson()));
  }
}
