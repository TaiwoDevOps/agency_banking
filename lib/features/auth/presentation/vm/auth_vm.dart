// ignore_for_file: unused_field

import 'dart:async';
import 'package:agency_banking/core/managers/base_api_method_vm.dart';
import 'package:agency_banking/features/auth/data/model/password_validate.dart';
import 'package:agency_banking/features/auth/data/model/user_dto.dart';
import 'package:agency_banking/features/nav/presentation/routes/routes.dart';
import 'package:agency_banking/functional_util/validators.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AuthVm extends BaseApiMethodVm {
  UserDto _user = UserDto.empty();
  UserDto get user => _user;
  set user(UserDto val) {
    _user = val;
    notifyListeners();
  }

  String _token = '';
  String get token => _token;
  set token(String val) {
    _token = val;
    notifyListeners();
  }

  PasswordValidationState passValidState = PasswordValidationState.initial();

  void onChanged(String input) {
    passValidState = passValidState.copyWith(
      has8CharactersMin: Validators.hasMinCharacters(input),
      hasUpperCase: Validators.hasUpperCase(input),
      hasSpecialCharacter: Validators.hasSpecialCharacter(input),
      hasNumber: Validators.hasNumber(input),
      hasLowerCase: Validators.hasLowerCase(input),
    );
    notifyListeners();
  }

  Future<void> login(BuildContext context) async {
    context.push(AppRoutes.home);
  }
}
