import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTextFormField extends StatelessWidget {
  const AppTextFormField({
    super.key,
    this.labelText,
    this.prefixText,
    this.initialValue,
    this.style,
    this.suffixIcon,
    this.inputType,
    this.onChanged,
    this.onEditingComplete,
    this.onSaved,
    this.validator,
    this.inputFormatters,
    this.maxLines = 1,
    this.focusNode,
    this.textAlign = TextAlign.start,
    this.obscureText = false,
    this.enableInteractiveSelection = true,
    this.hintText,
    this.prefixIcon,
    this.controller,
    this.enabled = true,
    this.showAsterisk = false,
    this.labelStyle,
    this.hintStyle,
    this.isLoading = false,
    this.readOnly = false,
    this.suffixText,
    this.decoration,
    this.autoValidateMode,
    this.borderRadius,
  });
  final String? labelText, prefixText;
  final String? initialValue;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextInputType? inputType;
  final String? Function(String? input)? validator;
  final Function(String input)? onChanged;
  final Function(String?)? onSaved;
  final Function()? onEditingComplete;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;
  final FocusNode? focusNode;
  final TextAlign textAlign;
  final String? hintText;
  final TextEditingController? controller;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final bool enableInteractiveSelection;
  final bool? obscureText;
  final bool enabled;
  final bool readOnly;
  final bool isLoading;
  final bool showAsterisk;
  final String? suffixText;
  final InputDecoration? decoration;
  final AutovalidateMode? autoValidateMode;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    final genericDecoration = OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.colorFromHex('#EDEEEF')),
      borderRadius: BorderRadius.all(
        Radius.circular(borderRadius ?? Insets.dim_8),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null) ...[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  labelText!,
                  style:
                      labelStyle ??
                      context.textTheme.bodySmall?.copyWith(
                        color: AppColors.colorFromHex('#3C434E'),
                      ),
                ),
              ),
              const XBox(Insets.dim_4),
              Visibility(
                visible: showAsterisk,
                child: Text(
                  '*',
                  style: TextStyle(
                    color: AppColors.borderColor,
                    fontSize: Insets.dim_12,
                  ),
                ),
              ),
            ],
          ),
          YBox(Insets.dim_6.h),
        ],
        IgnorePointer(
          ignoring: isLoading,
          child: TextFormField(
            controller: controller,
            cursorColor: AppColors.black,
            onSaved: (input) => onSaved?.call((input ?? '').trim()),
            autovalidateMode: autoValidateMode,
            onEditingComplete: onEditingComplete,
            obscureText: obscureText!,
            enableInteractiveSelection: enableInteractiveSelection,
            maxLines: maxLines,
            focusNode: focusNode,
            inputFormatters: inputFormatters,
            initialValue: initialValue,
            keyboardType: inputType,
            textAlign: textAlign,
            enabled: enabled,
            readOnly: readOnly,
            style:
                style ??
                context.textTheme.bodySmall!.copyWith(
                  color: AppColors.colorFromHex('#6B7280'),
                  fontSize: Insets.dim_14.w,
                ),
            decoration:
                decoration ??
                InputDecoration(
                  suffixStyle: const TextStyle(
                    color: AppColors.appPrimaryColor,
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                  ),
                  suffixText: suffixText,
                  prefixIcon: prefixIcon,
                  suffixIcon: suffixIcon,
                  hintText: hintText,
                  prefixText: prefixText,
                  labelStyle: labelStyle,
                  fillColor: Colors.white,
                  filled: true,
                  hintStyle:
                      hintStyle ??
                      context.textTheme.bodyMedium!.copyWith(
                        color: AppColors.black.withValues(alpha: .3),
                        fontSize: Insets.dim_14.w,
                        fontWeight: FontWeight.w400,
                      ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: Insets.dim_16,
                    vertical: 16.0,
                  ),
                  border: genericDecoration,
                  enabledBorder: genericDecoration,
                  focusedBorder: genericDecoration.copyWith(
                    borderSide: const BorderSide(
                      width: 1.3,
                      color: AppColors.appPrimaryColor,
                    ),
                  ),
                  focusedErrorBorder: genericDecoration.copyWith(
                    borderSide: BorderSide(
                      width: 1.3,
                      color: AppColors.colorFromHex('#E02323'),
                    ),
                  ),
                  errorBorder: genericDecoration.copyWith(
                    borderSide: BorderSide(
                      width: 1.3,
                      color: AppColors.colorFromHex('#E02323'),
                    ),
                  ),
                ),
            onChanged: onChanged,
            validator: validator,
          ),
        ),
      ],
    );
  }
}

InputDecoration getDropDownButtonDecoration({
  String? labelText,
  String? hintText,
  Widget? prefixIcon,
  Widget? textFieldIcon,
  double radius = 4.0,
}) {
  return InputDecoration(
    prefixIcon: prefixIcon,
    suffixIcon: textFieldIcon,
    border: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.borderColor),
      borderRadius: Corners.smBorder,
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.borderColor),
      borderRadius: Corners.smBorder,
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.borderColor),
      borderRadius: Corners.smBorder,
    ),
    focusedErrorBorder: const OutlineInputBorder(
      borderSide: BorderSide(width: 1.3, color: Colors.red),
      borderRadius: Corners.smBorder,
    ),
    disabledBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.scaffold),
      borderRadius: Corners.smBorder,
    ),
    hintText: hintText,
    labelText: labelText,
  );
}
