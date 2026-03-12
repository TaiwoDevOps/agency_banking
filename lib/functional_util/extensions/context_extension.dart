import 'package:agency_banking/core/data/auth_user_vm.dart';
import 'package:agency_banking/features/auth/data/model/user_dto.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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

extension AuthContext on BuildContext {
  UserModel get currentUser => read<AuthUserVM>().user;
  bool get currentUserLoading => read<AuthUserVM>().isLoading;

  Future<void> refreshAuth() async {
    await read<AuthUserVM>().refresh();
  }
}
