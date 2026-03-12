import 'package:agency_banking/core/error/failure.dart';
import 'package:agency_banking/core/mixins/use_case.dart';
import 'package:agency_banking/features/auth/data/model/user_dto.dart';
import 'package:agency_banking/features/auth/domain/auth_repo.dart';
import 'package:dartz/dartz.dart';

class LogInUseCase implements UseCase<UserModel, UserDto> {
  LogInUseCase({required this.repo});
  AuthRepository repo;

  @override
  Future<Either<Failure, UserModel>> call(UserDto params) {
    return repo.login(params);
  }
}
