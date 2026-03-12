import 'dart:async';

import 'package:agency_banking/core/error/failure.dart';
import 'package:agency_banking/core/repository/base_repo.dart';
import 'package:agency_banking/features/auth/data/ds/auth_local_datasource.dart';
import 'package:agency_banking/features/auth/data/ds/auth_remote_datasource.dart';
import 'package:agency_banking/features/auth/data/model/user_dto.dart';
import 'package:dartz/dartz.dart';

class AuthRepository {
  AuthRepository({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.repository,
  });

  final IAuthRemoteDataSource remoteDataSource;
  final IAuthLocalDataSource localDataSource;
  final Repository repository;

  Future<Either<Failure, UserModel>> login(UserDto requestDto) async {
    return repository.runGuard(() async {
      final response = await remoteDataSource.login(requestDto);
      await flushUserData();
      localDataSource.saveUserData(response);
      return response;
    });
  }

  Future<void> flushUserData() async {
    await localDataSource.flushUserData();
  }

  Future<UserModel> getUserData() async {
    final user = await localDataSource.getUserData();
    return user;
  }

  Future<UserModel> saveUserData(UserModel user) async {
    await localDataSource.saveUserData(user);

    return await getUserData();
  }
}
