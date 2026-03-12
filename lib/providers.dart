import 'package:agency_banking/core/data/auth_user_vm.dart';
import 'package:agency_banking/di/base_di_impl.dart';
import 'package:agency_banking/features/auth/presentation/vm/auth_vm.dart';
import 'package:agency_banking/features/home/home.dart';
import 'package:agency_banking/features/splash/vm/splash_vm.dart';
import 'package:agency_banking/features/transfer/presentation/vm/transfer_vm.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import 'ui_widgets/constants/theme.dart';

final List<SingleChildWidget> providers = <SingleChildWidget>[
  ChangeNotifierProvider<AppThemeVm>(create: (_) => sl<AppThemeVm>()),
  ChangeNotifierProvider<SplashScreenVm>(create: (_) => sl<SplashScreenVm>()),
  ChangeNotifierProvider<AuthVm>(create: (_) => sl<AuthVm>()),
  ChangeNotifierProvider<AuthUserVM>(create: (_) => sl<AuthUserVM>()),
  ChangeNotifierProvider<HomeVm>(create: (_) => sl<HomeVm>()),
  ChangeNotifierProvider<TransactionVm>(create: (_) => sl<TransactionVm>()),
];
