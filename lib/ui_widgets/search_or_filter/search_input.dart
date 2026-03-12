import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';

import 'package:flutter/material.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

List<String> lookUp(String query, List<String> list) {
  if (query.isEmpty) return list;
  return list
      .where((data) => data.toLowerCase().contains(query.toLowerCase()))
      .toList();
}

dynamic occupationLookUp(String query, dynamic list) {
  if (query.isEmpty) return list;
  return list
      .where(
        (data) => data.description.toLowerCase().contains(query.toLowerCase()),
      )
      .toList();
}

class SearchTextInputField extends StatelessWidget {
  const SearchTextInputField({
    this.hintText = 'Search ',
    this.showLeading = true,
    this.onChanged,
    this.controller,
    this.validator,
    this.labelText,
    this.focusNode,
    super.key,
  });
  final bool showLeading;
  final String hintText;
  final String? labelText;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final String? Function(String? input)? validator;

  @override
  Widget build(BuildContext context) {
    final genericDecoration = OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.borderColor),
      borderRadius: Corners.smBorder,
    );
    return AppTextFormField(
      controller: controller,
      onChanged: onChanged,
      validator: validator,
      labelText: labelText,
      focusNode: focusNode,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,
        hintText: hintText,
        hintStyle: context.textTheme.bodyMedium?.copyWith(
          color: Colors.grey,
          fontSize: 14,
        ),
        constraints: BoxConstraints(maxHeight: Insets.dim_44.h),
        contentPadding: EdgeInsets.symmetric(
          horizontal: showLeading ? 14.0 : 16.0,
        ),
        prefixIcon: showLeading
            ? Icon(
                PhosphorIcons.magnifyingGlass(),
                color: Colors.black.withValues(alpha: .65),
                size: 20,
              )
            : null,
        border: genericDecoration,
        enabledBorder: genericDecoration,
        focusedBorder: genericDecoration.copyWith(
          borderSide: const BorderSide(
            width: 1.3,
            color: AppColors.appPrimaryColor,
          ),
        ),
        focusedErrorBorder: genericDecoration.copyWith(
          borderSide: BorderSide(width: 1.3, color: AppColors.borderColor),
        ),
        errorBorder: genericDecoration.copyWith(
          borderSide: BorderSide(width: 1.3, color: AppColors.borderColor),
        ),
      ),
    );
  }
}
