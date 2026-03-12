import 'dart:async';

import 'package:agency_banking/core/error/failure.dart';
import 'package:agency_banking/core/repository/base_repo.dart';
import 'package:agency_banking/features/transfer/transfer.dart';
import 'package:dartz/dartz.dart';

class TransactionRepository {
  TransactionRepository({
    required this.remoteDataSource,
    required this.repository,
  });

  final ITransferRemoteDataSource remoteDataSource;
  final Repository repository;

  Future<Either<Failure, TransferModel>> postTransaction(
    TransferDto requestDto,
  ) async {
    return repository.runGuard(() async {
      final response = await remoteDataSource.postTransaction(requestDto);
      return response;
    });
  }
}
