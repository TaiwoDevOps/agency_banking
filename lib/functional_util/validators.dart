import 'dart:io';

import 'package:flutter/material.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';

class Validators {
  static String? Function(String?) validateAccountNumber({int maxLength = 10}) {
    return (String? value) {
      value = harmonize(value);
      const Pattern pattern = '^[0-9]';
      final regex = RegExp(pattern.toString());
      if (value.isEmpty || !regex.hasMatch(value)) {
        return 'Please enter a valid account number';
      }
      if (value.length < maxLength) {
        return 'Account number must be $maxLength digits';
      }
      return null;
    };
  }

  static String? Function(String?) validatePhoneNumber({int maxLength = 11}) {
    return (String? value) {
      value = harmonize(value);
      const Pattern pattern = '^[0-9]';
      final regex = RegExp(pattern.toString());
      if (value.isEmpty || !regex.hasMatch(value)) {
        return 'Invalid phone number';
      }
      if (value.length > maxLength) {
        return 'Phone number must be $maxLength digits';
      }
      return null;
    };
  }

  static String? Function(String?) validateOtp({
    int maxLength = 6,
    String? error,
  }) {
    return (String? value) {
      value = harmonize(value);
      const Pattern pattern = '^[0-9]';
      final regex = RegExp(pattern.toString());
      if (value.isEmpty || !regex.hasMatch(value)) {
        return error ?? 'Please enter a valid OTP number';
      }
      if (value.length < maxLength) {
        return error ?? 'OTP number must be an $maxLength characters digits';
      }
      return null;
    };
  }

  static String? Function(String?) confirmPin({
    int maxLength = 6,
    required String pin,
  }) {
    return (String? value) {
      value = harmonize(value);
      const Pattern pattern = '^[0-9]';
      final regex = RegExp(pattern.toString());
      if (value.isEmpty || !regex.hasMatch(value)) {
        return 'Please enter a valid PIN';
      }
      if (value.length < maxLength) {
        return 'PIN must be $maxLength digits';
      }
      if (value != pin) {
        return 'PIN does not match';
      }
      return null;
    };
  }

  static String? validateEmail({required String? value, String? error}) {
    const Pattern emailPattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    final regex = RegExp(emailPattern.toString());
    if (harmonize(value).isEmpty || !regex.hasMatch(harmonize(value))) {
      return error ?? 'Invalid email';
    } else {
      return null;
    }
  }

  static String? Function(String?) validateString({
    int minLength = 1,
    int? maxLength,
    String? error,
  }) {
    return (String? value) {
      final res = harmonize(value);
      if (res.isEmpty && res.length < minLength) {
        return error ?? 'Field is required.';
      }

      if (maxLength != null) {
        if (minLength == maxLength && res.length != minLength) {
          return error ?? 'Field must be $minLength digits';
        }
        if (res.length < minLength || res.length > maxLength) {
          return error ?? 'Field must be $minLength-$maxLength digits';
        }
      }
      if (res.length < minLength) {
        return error ?? 'Field must have a minimum of $minLength digits';
      }
      if (maxLength != null && res.length < maxLength) {
        return error ?? 'Field must not have more than $maxLength digits';
      }
      return null;
    };
  }

  static String? validateDate(String? value) {
    const error = 'Field must be a valid date';
    final res = harmonize(value);

    if (res.isNotEmpty) {
      return 'Field is required.';
    }
    if (res.length != 10) {
      return error;
    }
    final day = res.substring(0, 2).toInt();
    final month = res.substring(3, 5).toInt();
    final year = res.substring(6, 10).toInt();
    if (day == -1 ||
        month == -1 ||
        year == -1 ||
        day > 31 ||
        month > 12 ||
        year < 1900) {
      return error;
    }
    return null;
  }

  static String? Function(String?) validatePassword({
    int minLength = 8,
    int maxLength = 255,
  }) {
    return (String? value) {
      final res = harmonize(value);

      if (res.isEmpty) {
        return 'Password is required';
      } else if (res.length < minLength || res.length > maxLength) {
        return 'Password must be at least $minLength characters';
      } else if (!RegExp(
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%\^&\*])',
      ).hasMatch(res)) {
        return 'Password does not meet requirement';
      }
      return null;
    };
  }

  static String? Function(String?) validateConfirmPassword(
    String other, {
    int minLength = 8,
    int maxLength = 255,
  }) {
    return (String? value) {
      final res = harmonize(value);
      final otherValue = harmonize(other);

      if (res.isEmpty || otherValue.isEmpty) {
        return 'Password is required';
      } else if (res.length < minLength || res.length > maxLength) {
        return 'Password must be at least $minLength characters';
      } else if (!RegExp(
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%\^&\*])',
      ).hasMatch(res)) {
        return 'Password does not meet requirement';
      } else if (res != otherValue) {
        return 'Password mismatch';
      }
      return null;
    };
  }

  static String? Function(File) validateFile([String? error]) {
    return (File file) {
      if (file.path.isEmpty) {
        return error ?? 'Invalid File.';
      }
      return null;
    };
  }

  static String? Function(String?) validateAmount({
    double? minAmount,
    double? maxAmount,
    String? error,
  }) {
    return (String? value) {
      value = harmonizeNumber(value);
      if (!RegExp(r'^\d+(\.\d{1,3})?$').hasMatch(value)) {
        Log().debug('validateAmount $value');
        return error ?? 'Not a valid amount.';
      }

      if (value.isEmpty) {
        return error ?? 'Amount is required.';
      }

      final amount = double.tryParse(value);

      if (amount == null || amount == 0) {
        return error ?? 'Invalid Amount.';
      }

      if (minAmount != null && amount < minAmount) {
        return error ?? "Min Amount: ${Money().formatValue(minAmount.toInt())}";
      }
      if (maxAmount != null && amount > maxAmount) {
        return error ??
            "Amount can't be above ${Money().formatValue(maxAmount.toInt())}";
      }
      return null;
    };
  }

  static String? Function(String?) validateDiffChange(
    FormFieldState<String> field, [
    String? error,
  ]) {
    return (String? value) {
      value = harmonize(value);
      if (field.value != value) {
        return error ?? "Values don't match";
      }
      return null;
    };
  }

  static String harmonize(String? value) =>
      value == null ? '' : value.replaceAll(',', '').trim();

  static String harmonizeNumber(String? value) => value == null
      ? ''
      : value
            .toString()
            .replaceAll(RegExp('[A-Za-b]+'), '')
            .replaceAll(',', '')
            .trim();

  static bool hasSpecialCharacter(String? value) {
    final res = harmonize(value);
    if (res.isEmpty) return false;
    const specialChars = "<>@!#\$%^&*()_+[]{}?:;|'\"\\,./~`-=";
    for (var i = 0; i < specialChars.length; i++) {
      if (res.contains(specialChars[i])) {
        return true;
      }
    }
    return false;
  }

  static bool hasMinCharacters(String? value, {int minLength = 8}) {
    if (harmonize(value).length < minLength) {
      return false;
    }
    return true;
  }

  static bool hasNumber(String? value) {
    if (harmonize(value).isEmpty) return false;
    const Pattern pattern = r'\d+';
    final regex = RegExp(pattern.toString());
    if (regex.hasMatch(harmonize(value))) return true;
    return false;
  }

  static bool hasUpperCase(String? value) {
    if (harmonize(value).isEmpty) return false;
    const Pattern pattern = '[A-Z]+';
    final regex = RegExp(pattern.toString());
    if (regex.hasMatch(harmonize(value))) return true;
    return false;
  }

  static bool hasLowerCase(String? value) {
    if (harmonize(value).isEmpty) return false;
    const Pattern pattern = '[a-z]+';
    final regex = RegExp(pattern.toString());
    if (regex.hasMatch(harmonize(value))) return true;
    return false;
  }
}
