// ignore_for_file: unused_field

import 'dart:async';
import 'package:agency_banking/core/core_app_utils/api_results.dart';
import 'package:agency_banking/core/managers/base_api_method_vm.dart';
import 'package:agency_banking/features/auth/data/model/password_validate.dart';
import 'package:agency_banking/features/auth/data/model/user_dto.dart';
import 'package:agency_banking/features/auth/domain/auth_use_case.dart';
import 'package:agency_banking/features/nav/presentation/routes/routes.dart';
import 'package:agency_banking/functional_util/validators.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AuthVm extends BaseApiMethodVm {
  AuthVm({required LogInUseCase logInUseCase}) : _logInUseCase = logInUseCase;

  final LogInUseCase _logInUseCase;

  //----------------------------------------------------------------------------
  // --- API Result States ---
  //----------------------------------------------------------------------------
  ApiResult<UserModel> loginRES = ApiResult<UserModel>.idle();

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

  Future<void> login(BuildContext context, UserDto loginParam) async {
    await executeApiCall<UserModel>(
      () async => _logInUseCase(loginParam),
      (res) => loginRES = res,
      onSuccess: (data) {
        context.push(AppRoutes.home);
      },
      onFailure: (f) {},
    );
  }
}
