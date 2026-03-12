import 'dart:async';

import 'package:agency_banking/core/core_app_utils/app_setups.dart';

Future<void> main() async {
  await AppSetups.runSetups(enableLogging: true);
}
