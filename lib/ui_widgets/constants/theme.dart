import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:agency_banking/functional_util/extensions/context_extension.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';

class AppThemeVm extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}

class AppTheme {
  AppTheme._();

  static ThemeData _baseTheme(BuildContext context) => ThemeData(
    primaryColor: AppColors.appPrimaryColor,
    scaffoldBackgroundColor: AppColors.scaffold,
    sliderTheme: SliderThemeData(
      showValueIndicator: ShowValueIndicator.onDrag,
      overlayShape: SliderComponentShape.noThumb,
      padding: EdgeInsets.symmetric(
        horizontal: Insets.dim_14.w,
        vertical: Insets.dim_12.h,
      ),
      valueIndicatorTextStyle: context.textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: Insets.dim_16.sp,
        color: AppColors.white,
      ),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        color: AppColors.black,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        color: AppColors.black,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        color: AppColors.black,
        fontWeight: FontWeight.w500,
      ),
      titleMedium: TextStyle(
        fontSize: 18,
        color: AppColors.black,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        color: AppColors.black,
        fontWeight: FontWeight.w500,
      ),
      bodySmall: TextStyle(
        fontSize: 14,
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.2,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          vertical: Insets.dim_8,
          horizontal: Insets.dim_12,
        ),
        shadowColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: Corners.xsBorder),
        backgroundColor: AppColors.appPrimaryColor,
        foregroundColor: Colors.white,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.scaffold,
      selectedItemColor: AppColors.appPrimaryColor,
      unselectedItemColor: AppColors.borderColor,
      type: BottomNavigationBarType.fixed,
    ),
    iconTheme: const IconThemeData(color: AppColors.appPrimaryColor),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconColor: WidgetStateProperty.all<Color>(AppColors.appPrimaryColor),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Insets.dim_10),
          ),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Insets.dim_10),
          ),
        ),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.appPrimaryColor,
    ),
    appBarTheme: const AppBarTheme(
      titleTextStyle: TextStyle(
        fontSize: 16,
        color: Colors.black,
        fontWeight: FontWeight.w500,
      ),
      iconTheme: IconThemeData(color: Colors.black),
      backgroundColor: AppColors.scaffold,
      elevation: 0,
      centerTitle: false,
    ),
    buttonTheme: const ButtonThemeData(
      buttonColor: AppColors.appPrimaryColor,
      textTheme: ButtonTextTheme.accent,
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        vertical: Insets.dim_8,
        horizontal: Insets.dim_10,
      ),
      border: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Insets.dim_6),
        borderSide: BorderSide(color: AppColors.borderColor),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Insets.dim_6),
        borderSide: BorderSide(color: AppColors.borderColor),
      ),
      labelStyle: const TextStyle(color: AppColors.black),
      hintStyle: TextStyle(color: AppColors.borderColor),
    ),
    tabBarTheme: const TabBarThemeData(
      indicatorColor: AppColors.appPrimaryColor,
    ),
  );

  static ThemeData defaultTheme(BuildContext context) =>
      _baseTheme(context).copyWith(
        brightness: Brightness.light,
        textTheme: GoogleFonts.soraTextTheme(_baseTheme(context).textTheme),
      );

  static ThemeData darkTheme(BuildContext context) =>
      _baseTheme(context).copyWith(
        brightness: Brightness.dark,
        textTheme: GoogleFonts.soraTextTheme(_baseTheme(context).textTheme),
      );
}
