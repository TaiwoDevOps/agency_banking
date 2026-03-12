import 'package:agency_banking/core/data/cache/secured_st_impl.dart';
import 'package:agency_banking/features/auth/data/ds/auth_local_datasource.dart';
import 'package:agency_banking/features/auth/data/ds/auth_remote_datasource.dart';
import 'package:agency_banking/features/home/home.dart';
import 'package:agency_banking/features/transfer/transfer.dart';
import 'package:get_it/get_it.dart';

void dsDi(GetIt getIt) {
  getIt.registerLazySingleton<IAuthLocalDataSource>(
    () => AuthLocalDataSource(getIt<SecureLocalCache>()),
  );
  getIt.registerFactory<IAuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt()),
  );
  getIt.registerLazySingleton<AccountLocalDataSource>(
    () => AccountLocalDataSourceImpl(),
  );
  getIt.registerLazySingleton<ITransferRemoteDataSource>(
    () => TransferRemoteDataSourceImpl(getIt()),
  );
}
