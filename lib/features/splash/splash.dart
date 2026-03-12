import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:agency_banking/ui_widgets/constants/constants.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.appPrimaryColor,
        image: DecorationImage(
          image: AssetImage(bgImageJpg),
          fit: BoxFit.fitHeight,
        ),
      ),
    );
  }
}
