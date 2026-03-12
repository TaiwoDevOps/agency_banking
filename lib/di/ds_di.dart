import 'package:agency_banking/features/home/home.dart';
import 'package:agency_banking/features/transfer/transfer.dart';
import 'package:get_it/get_it.dart';

void dsDi(GetIt getIt) {
  getIt.registerLazySingleton<AccountLocalDataSource>(
    () => AccountLocalDataSourceImpl(),
  );
  getIt.registerLazySingleton<ITransferRemoteDataSource>(
    () => TransferRemoteDataSourceImpl(getIt()),
  );
}
