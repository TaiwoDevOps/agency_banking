import 'package:agency_banking/core/data/auth_user_vm.dart';
import 'package:agency_banking/di/base_di_impl.dart';
import 'package:agency_banking/features/auth/presentation/screens/login.dart';
import 'package:agency_banking/features/home/presentation/screen/home_screen.dart';
import 'package:agency_banking/features/nav/presentation/error/errors.dart';
import 'package:agency_banking/features/nav/presentation/routes/routes.dart';
import 'package:agency_banking/features/nav/presentation/screen/bottom_nav.dart';
import 'package:agency_banking/features/nav/presentation/screen/tab.dart';
import 'package:agency_banking/features/splash/splash.dart';
import 'package:agency_banking/features/transfer/presentation/screen/success_screen.dart';
import 'package:agency_banking/features/transfer/transfer.dart';
import 'package:agency_banking/functional_util/extensions/extensions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final _savedArgs = {};

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'shell',
);

///use the args registry for situations where multiple nested routes have different argument requirements
T? argsRegistry<T>(String key, Object? args) {
  if (args == null) {
    return null;
  }
  if (args is T) {
    _savedArgs[key] = args;
  }
  return _savedArgs[key] as T;
}

GoRouter getBaseRouter() {
  return GoRouter(
    initialLocation: AppRoutes.root,
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: kDebugMode,
    refreshListenable: sl<AuthUserVM>(),
    routes: [
      GoRoute(
        path: AppRoutes.root,
        builder: (context, state) {
          return const SplashScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) {
          return const SplashScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) {
          return const LoginScreen();
        },
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (BuildContext context, GoRouterState state, Widget child) {
          AppTab? tab;
          bool? hideNav;
          if (state.fullPath != null) {
            if (state.fullPath!.split('/')[1] == 'tab') {
              final tabName = state.fullPath!.split('/')[2];
              tab = AppTabUtil.fromString(tabName);
              try {
                hideNav = state.fullPath!.split('/')[3].isNotEmpty;
              } catch (e) {
                hideNav = false;
              }
              if (tab == null) {
                throw PageNotFoundException(state.fullPath!);
              }
            }
          }

          return Scaffold(
            body: Column(
              children: [
                Expanded(child: child),
                if (tab != null)
                  BottomNavigationContainer(
                    selectedTab: tab,
                    hideNav: hideNav ?? false,
                  ),
              ],
            ),
          );
        },
        routes: <RouteBase>[
          GoRoute(
            path: AppRoutes.home,
            builder: (context, state) {
              return const HomeScreen();
            },
            routes: [
              GoRoute(
                path: AppRoutes.transaction.routeSplitter(),
                builder: (context, state) {
                  return const TransferScreen();
                },
                routes: [
                  GoRoute(
                    path: AppRoutes.success.routeSplitter(),
                    builder: (context, state) {
                      return const SuccessScreen();
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
