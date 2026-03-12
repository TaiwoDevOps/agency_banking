import 'package:agency_banking/features/nav/presentation/routes/routes.dart';
import 'package:agency_banking/features/splash/anima.dart';
import 'package:agency_banking/features/splash/vm/splash_vm.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:agency_banking/ui_widgets/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SplashScreenVm(),
      child: AnimatedSplashScreen(
        nextRoute: AppRoutes.login,
        backgroundColor: AppColors.appPrimaryColor,
        config: SplashScreenConfig(
          initialDelay: 50.milliseconds,
          scaleAnimationDuration: 80.milliseconds,
          fadeOutDuration: 10.milliseconds,
          initialScale: 1.0,
          finalScale: 1.0,
          scaleAnimationCurve: Curves.elasticOut,
          fadeOutCurve: Curves.easeInCubic,
        ),
        child: Image.asset(
          bgImage,
        ), // Given the idea app logo, this config can make splash screen a lot more beautiful
      ),
    );
  }
}
