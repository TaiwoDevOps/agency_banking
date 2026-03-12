import 'package:agency_banking/ui_widgets/constants/theme.dart';
import 'package:get_it/get_it.dart';

void registerVM(GetIt getIt) {
  getIt.registerLazySingleton(AppThemeVm.new);
}
