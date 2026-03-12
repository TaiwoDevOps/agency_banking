import 'package:flutter/material.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';

extension ContextExtension on BuildContext {
  double getHeight([double factor = 1]) {
    assert(factor != 0, 'factor must be greater than 0');
    return MediaQuery.of(this).size.height * factor;
  }

  double getWidth([double factor = 1]) {
    assert(factor != 0, 'factor must be greater than 0');
    return MediaQuery.of(this).size.width * factor;
  }

  double get height => getHeight();
  double get width => getWidth();

  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Returns the current wallet of the user.
  // DashboardWalletDto wallet() {
  //   if (read<DashboardVm>().dashWallets.isNotEmpty) {
  //     return read<DashboardVm>().dashWallets.first;
  //   } else {
  //     return DashboardWalletDto.empty();
  //   }
  // }

  /// Returns the current wallet of the user.
  // AuthUserResponseObj user() => read<DashboardVm>().authUser;

  CurrencyModel currency() => ngn;

  Money money() => Money(currency());
}

extension WidgetExtension on Widget {
  Widget onTap(VoidCallback action, {bool opaque = true}) {
    return GestureDetector(
      behavior: opaque ? HitTestBehavior.opaque : HitTestBehavior.deferToChild,
      onTap: action,
      child: this,
    );
  }
}
