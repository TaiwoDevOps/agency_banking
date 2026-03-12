import 'package:agency_banking/features/home/home.dart';
import 'package:get_it/get_it.dart';

void useCases(GetIt getIt) {
  getIt.registerLazySingleton(() => SearchAccountsUseCase(getIt()));
}
