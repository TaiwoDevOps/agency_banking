import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';

class DeBouncer {
  DeBouncer({required this.milliseconds});
  final int milliseconds;
  VoidCallback? action;
  Timer? _timer;

  void run(VoidCallback action) {
    if (_timer != null) {
      _timer?.cancel();
    }

    _timer = Timer(milliseconds.milliseconds, action);
  }
}
