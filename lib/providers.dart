import 'package:agency_banking/di/base_di_impl.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import 'ui_widgets/constants/theme.dart';

final List<SingleChildWidget> providers = <SingleChildWidget>[
  ChangeNotifierProvider<AppThemeVm>(create: (_) => sl<AppThemeVm>()),
];
