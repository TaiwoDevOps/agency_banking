import 'package:agency_banking/core/core.dart';
import 'package:agency_banking/core/managers/http_mgr.dart';
import 'package:agency_banking/core/managers/network_mgr.dart';
import 'package:agency_banking/di/ds_di.dart';
import 'package:agency_banking/di/repo_di.dart';
import 'package:agency_banking/di/use_case_di.dart';
import 'package:agency_banking/di/vm_di.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator(
  Flavor flavor, {
  bool enableLogging = true,
}) async {
  //storage
  _registerStorage();
  dsDi(sl);
  repoDi(sl);
  useCases(sl);
  registerVM(sl);
  // register others
  await _registerOthers(flavor, enableLogging);
}

// Any other class
Future<void> _registerOthers(Flavor flavor, bool enableLogging) async {
  const secureStorage = FlutterSecureStorage();
  final connectivity = Connectivity();

  final sharePreference = await SharedPreferences.getInstance();

  sl
    ..registerFactory<SharedPreferences>(() => sharePreference)
    ..registerSingleton(AppEnvManager(flavor))
    ..registerSingleton(secureStorage)
    ..registerSingleton(connectivity)
    ..registerSingleton(
      HttpManager(
        cache: sl<SecureLocalCache>(),
        baseUrl: AppConfig.baseUrl,
        enableLogging: enableLogging,
      ),
    )
    ..registerSingleton(NetworkManager(sl()));
}

void _registerStorage() {
  sl
    ..registerFactory<SharedPrefLocalCache>(() => SharedPrefLocalCache(sl()))
    ..registerFactory<SecureLocalCache>(() => SecureLocalCache(sl()));
}
