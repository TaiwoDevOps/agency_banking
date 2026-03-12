import 'package:agency_banking/features/nav/presentation/router/base_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:agency_banking/providers.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';

import 'package:flutter/material.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:provider/provider.dart';

class ProductApp extends StatefulWidget {
  const ProductApp({super.key});

  @override
  State<ProductApp> createState() => _ProductAppState();
}

class _ProductAppState extends State<ProductApp> {
  final router = getBaseRouter();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 935),
      minTextAdapt: true,
      splitScreenMode: true,
      ensureScreenSize: true,
      builder: (_, child) => OverlaySupport.global(
        child: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: MultiProvider(
            providers: providers,
            child: Consumer<AppThemeVm>(
              builder: (context, themeVm, _) {
                return MaterialApp.router(
                  title: 'Agency Banking ',
                  theme: themeVm.isDarkMode
                      ? AppTheme.darkTheme(context)
                      : AppTheme.defaultTheme(context),
                  debugShowCheckedModeBanner: false,
                  routerConfig: router,
                  builder: (context, child) => child ?? Container(),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
