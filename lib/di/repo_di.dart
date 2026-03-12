import 'package:agency_banking/features/home/home.dart';
import 'package:get_it/get_it.dart';

void repoDi(GetIt getIt) {
  getIt.registerLazySingleton<AccountRepository>(
    () => AccountRepositoryImpl(getIt()),
  );
}
