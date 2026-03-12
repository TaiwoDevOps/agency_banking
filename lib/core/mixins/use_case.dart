// ignore_for_file: one_member_abstracts
import 'package:agency_banking/core/error/failure.dart';
import 'package:dartz/dartz.dart' as core;

abstract class UseCase<T, Params> {
  Future<core.Either<Failure, T>> call(Params params);
}

class NoParams {}
