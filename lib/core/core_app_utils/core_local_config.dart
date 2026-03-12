import 'package:agency_banking/di/base_di_impl.dart';

enum Flavor { development }

class AppEnvManager {
  AppEnvManager(this._flavor);
  final Flavor _flavor;

  static AppEnvManager get instance {
    return sl<AppEnvManager>();
  }

  Flavor getEnvironment() => _flavor;

  bool get envIsTest => _flavor == Flavor.development;
}

extension AppConfig on Flavor {
  R fold<R>({required R Function(String) ifDevelopment}) {
    switch (this) {
      case Flavor.development:
        return ifDevelopment(Flavor.development.name);
    }
  }

  static late Map<String, String> _constants;

  static void setEnvironment(Flavor environment) {
    switch (environment) {
      case Flavor.development:
        _constants = _Constants.developmentConstants;
        break;
    }
  }

  static Map<String, String> get constants {
    return _constants;
  }

  static String get baseUrl {
    return _constants[_Constants.baseUrl]!;
  }

  static String get appName {
    return _constants[_Constants.appName]!;
  }

  static String get flavor {
    return _constants[_Constants.flavor]!;
  }
}

class _Constants {
  static const baseUrl = 'BASE_URL';
  static const appName = 'APP_NAME';
  static const flavor = 'FLAVOR_NAME';

  static Map<String, String> developmentConstants = {
    baseUrl: handleRemote(baseUrl),
    appName: 'Agency Banking Test',
    flavor: Flavor.development.name,
  };
}

// Note- refactor the env remote variables to use the same key name
String handleRemote(String env) {
  if (env == 'BASE_URL') {
    return const String.fromEnvironment('BASE_URL');
  } else {
    return 'UNDEFINED';
  }
}
