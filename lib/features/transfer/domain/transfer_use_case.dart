import 'package:agency_banking/core/core.dart';
import 'package:agency_banking/features/transfer/transfer.dart';
import 'package:dartz/dartz.dart';

class PostTransactionUseCase implements UseCase<TransferModel, TransferDto> {
  PostTransactionUseCase({required this.repo});
  TransactionRepository repo;

  @override
  Future<Either<Failure, TransferModel>> call(TransferDto params) {
    return repo.postTransaction(params);
  }
}
