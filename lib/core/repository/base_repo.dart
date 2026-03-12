import 'package:agency_banking/core/core.dart';
import 'package:agency_banking/core/managers/network_mgr.dart';
import 'package:agency_banking/di/base_di_impl.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:dartz/dartz.dart';

// ignore: one_member_abstracts
abstract class Repository {
  Future<Either<Failure, T>> runGuard<T>(Future<T> Function() call);
}

class RepositoryImpl extends Repository {
  RepositoryImpl({NetworkManager? networkNotifier})
    : _networkNotifier = networkNotifier ?? sl<NetworkManager>();
  final NetworkManager _networkNotifier;

  Future<bool> get hasNetwork async {
    return _networkNotifier.hasNetwork();
  }

  @override
  Future<Either<Failure, T>> runGuard<T>(Future<T> Function() call) async {
    if (await hasNetwork) {
      try {
        final result = await call();
        return Right(result);
      } catch (e) {
        Log().debug('From the repository  ==$e');

        // Handle all exceptions here
        if (e is SessionExpiredServerException) {
          return Left(SessionFailure(e.message));
        }
        if (e is AfrException) {
          return Left(ServerFailure(e.message));
        }
        if (e is InvalidArgOrDataException) {
          return Left(InvalidArgOrDataFailure());
        }
        return Left(UnexpectedFailure());
      }
    }
    return Left(NetworkFailure());
  }
}
