import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';

const kFontFamily = 'Gilroy';
const kAnimationDuration = Duration(milliseconds: 200);

class CacheKeys {
  static const authData = 'auth_data';
  static const token = 'accessToken';
  static const phone = 'phone_number';
  static const password = 'user_password';
  static const biometric = 'biometric';
  static const pinBiometrics = 'pinBiometrics';
  static const reveal = 'reveal';
  static const wallets = 'wallets';
}

class AppColors {
  static const textHeaderColor = Color(0xFF333D47);
  static const textBodyColor = Color(0xFF6C7884);

  static const scaffold = Color(0xFFFFFFFF);
  static const appPrimaryColor = Color(0xFF001C45);
  static const black = Color(0xFF000000);
  static const white = Color(0xFFFFFFFF);
  static Color borderColor = const Color(0xFFD9D9D9);

  static const resultColors = [
    Color(0xFF6C63FF),
    Color(0xFF00C896),
    Color(0xFFFF6B6B),
    Color(0xFFFFB347),
    Color(0xFF4FC3F7),
    Color(0xFFAB47BC),
    Color(0xFF26A69A),
  ];

  // a dynamic color method that takes a hex string and returns a Color object
  static Color colorFromHex(String hexColor) {
    try {
      final buffer = StringBuffer();
      if (hexColor.length == 6 || hexColor.length == 7) {
        buffer.write('ff'); // add alpha value if not present
      }
      buffer.write(hexColor.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (e) {
      return Colors.grey; // return a default color in case of error
    }
  }

  static Color randomColor() {
    return Colors.primaries[Random().nextInt(Colors.primaries.length)];
  }
}

class Corners {
  static const Radius rsRadius = Radius.circular(Insets.dim_4); //really small
  static const BorderRadius rsBorder = BorderRadius.all(
    rsRadius,
  ); //really small

  static const Radius xsRadius = Radius.circular(Insets.dim_8);
  static const BorderRadius xsBorder = BorderRadius.all(xsRadius);

  static const Radius smRadius = Radius.circular(Insets.dim_12);
  static const BorderRadius smBorder = BorderRadius.all(smRadius);

  static const Radius mdRadius = Radius.circular(Insets.dim_16);
  static const BorderRadius mdBorder = BorderRadius.all(mdRadius);

  static const Radius lgRadius = Radius.circular(Insets.dim_20);
  static const BorderRadius lgBorder = BorderRadius.all(lgRadius);

  static const Radius xlRadius = Radius.circular(50);
  static const BorderRadius xlBorder = BorderRadius.all(xlRadius);
}

class XBox extends StatelessWidget {
  const XBox(this._width, {super.key});

  final double _width;
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: _width.w);
  }
}

class YBox extends StatelessWidget {
  const YBox(this._height, {super.key});

  final double _height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: _height.h);
  }
}
