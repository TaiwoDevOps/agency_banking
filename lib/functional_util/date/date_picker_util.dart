import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';

class DatePickerUtil {
  /// Shows an adaptive date picker.
  /// You can set [initialDate], [firstDate], and [lastDate] for custom logic.
  static Future<void> adaptive(
    BuildContext context, {
    required Function(DateTime) onDateTimeChanged,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    final now = DateTime.now();
    final initialDate0 = initialDate ?? now;
    final firstDate0 = firstDate ?? DateTime(now.year - 100);
    final lastDate0 = lastDate ?? DateTime(now.year + 100);

    if (Platform.isIOS) {
      final chosenDate = await cupertinoDatePicker(
        context,
        onDateTimeChanged: onDateTimeChanged,
        initialDate: initialDate0,
        minimumDate: firstDate0,
        maximumDate: lastDate0,
      );
      onDateTimeChanged(chosenDate);
    } else {
      await androidDatePicker(
        context,
        onDateTimeChanged: onDateTimeChanged,
        initialDate: initialDate0,
        firstDate: firstDate0,
        lastDate: lastDate0,
      );
    }
  }

  static Future<DateTime> cupertinoDatePicker(
    BuildContext context, {
    required Function(DateTime) onDateTimeChanged,
    DateTime? initialDate,
    DateTime? minimumDate,
    DateTime? maximumDate,
  }) async {
    var chosenDate = initialDate ?? DateTime.now();
    try {
      await showCupertinoModalPopup(
        context: context,
        builder: (_) {
          return Container(
            height: 400.h,
            color: const Color.fromARGB(255, 255, 255, 255),
            child: Column(
              children: [
                SizedBox(
                  height: 350.h,
                  child: CupertinoDatePicker(
                    minimumDate: minimumDate ?? DateTime.now(),
                    maximumDate:
                        maximumDate ??
                        DateTime.now().add(const Duration(days: 3650)),
                    initialDateTime: initialDate ?? DateTime.now(),
                    mode: CupertinoDatePickerMode.date,
                    onDateTimeChanged: (datePicked) {
                      chosenDate = datePicked;
                      onDateTimeChanged(datePicked);
                    },
                  ),
                ),
              ],
            ),
          );
        },
      );
    } catch (e) {
      Log().error(e.toString());
    }
    return chosenDate;
  }

  static Future<void> androidDatePicker(
    BuildContext context, {
    required Function(DateTime) onDateTimeChanged,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    try {
      final dateTime = await showDatePicker(
        context: context,
        initialDate: initialDate ?? DateTime.now(),
        firstDate: firstDate ?? DateTime(DateTime.now().year - 100),
        lastDate: lastDate ?? DateTime(DateTime.now().year + 100),
        keyboardType: TextInputType.datetime,
        builder: (_, __) {
          return Theme(
            data: ThemeData.light().copyWith(
              colorScheme: const ColorScheme.light(
                primary: AppColors.appPrimaryColor,
              ),
            ),
            child: __!,
          );
        },
      );

      if (dateTime != null) {
        onDateTimeChanged(dateTime);
      }
    } catch (e) {
      Log().error(e.toString());
    }
  }
}
