import 'dart:async';

import 'package:agency_banking/core/core.dart';
import 'package:agency_banking/di/base_di_impl.dart' as locator;
import 'package:flutter/services.dart';

import 'package:flutter/material.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';

class AppSetups {
  static Future<void> runSetups({
    Flavor environment = Flavor.development,
    bool enableLogging = false,
  }) async {
    WidgetsFlutterBinding.ensureInitialized();
    // init logger
    Log.init();

    // set the environment
    AppConfig.setEnvironment(environment);
    // init service locator => 1
    await locator.initServiceLocator(environment, enableLogging: enableLogging);

    // set default device orientation
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    runZonedGuarded(() {
      WidgetsFlutterBinding.ensureInitialized();

      runApp(const ProductApp());
    }, (error, trace) {});
  }
}
