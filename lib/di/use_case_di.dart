import 'package:agency_banking/features/auth/domain/auth_use_case.dart';
import 'package:agency_banking/features/home/home.dart';
import 'package:agency_banking/features/transfer/domain/transfer_use_case.dart';
import 'package:get_it/get_it.dart';

void useCases(GetIt getIt) {
  getIt.registerLazySingleton(() => LogInUseCase(repo: getIt()));
  getIt.registerLazySingleton(() => SearchAccountsUseCase(getIt()));
  getIt.registerLazySingleton(() => PostTransactionUseCase(repo: getIt()));
}
