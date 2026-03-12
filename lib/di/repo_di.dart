import 'package:agency_banking/core/repository/base_repo.dart';
import 'package:agency_banking/features/auth/domain/auth_repo.dart';
import 'package:agency_banking/features/home/home.dart';
import 'package:agency_banking/features/transfer/transfer.dart';
import 'package:get_it/get_it.dart';

void repoDi(GetIt getIt) {
  getIt.registerFactory(
    () => AuthRepository(
      remoteDataSource: getIt(),
      localDataSource: getIt(),
      repository: getIt(),
    ),
  );
  getIt.registerFactory<Repository>(RepositoryImpl.new);
  getIt.registerLazySingleton<AccountRepository>(
    () => AccountRepositoryImpl(getIt()),
  );
  getIt.registerFactory(
    () => TransactionRepository(remoteDataSource: getIt(), repository: getIt()),
  );
}
