import 'package:agency_banking/core/data/auth_user_vm.dart';
import 'package:agency_banking/features/auth/presentation/vm/auth_vm.dart';
import 'package:agency_banking/features/home/presentation/vm/home_vm.dart';
import 'package:agency_banking/features/splash/vm/splash_vm.dart';
import 'package:agency_banking/features/transfer/transfer.dart';
import 'package:agency_banking/ui_widgets/constants/theme.dart';
import 'package:get_it/get_it.dart';

void registerVM(GetIt getIt) {
  getIt
    ..registerLazySingleton(AppThemeVm.new)
    ..registerFactory(() => SplashScreenVm())
    ..registerFactory(() => AuthVm(logInUseCase: getIt()))
    ..registerLazySingleton<AuthUserVM>(AuthUserVM.new)
    ..registerLazySingleton(() => HomeVm(getIt()))
    ..registerFactory(() => TransactionVm(postTransUseCase: getIt()));
}
