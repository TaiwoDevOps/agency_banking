import 'package:agency_banking/features/nav/presentation/screen/tab.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';

class AppRoutes {
  static const root = '/';
  static const splash = '/splash';

  //auth screen
  static const login = '/login';
  static const pickUserType = '/login/pick-user-type';
  static const updatePassword = '/login/update-password';
  static const resetEmailSent = '/login/reset-email-sent';

  // tab routes
  static String tab(AppTab tab) {
    Log().debug('the tab is $tab');
    return '/tab/${tab.toString().split('.').last}';
  }

  //home tab routes
  static const String home = '/tab/home';
  static const String transaction = '$home/transaction';
  static const String success = '$transaction/success';
}
