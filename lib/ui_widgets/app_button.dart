import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:flutter/material.dart';

class AppGreyButton extends AppButton {
  AppGreyButton({
    required super.textTitle,
    required super.action,
    super.fullWidth,
    super.deActivate,
    bool super.showLoading = false,
    super.key,
  }) : super(color: AppColors.white, backgroundColor: AppColors.borderColor);
}

class AppOutlineButton extends AppButton {
  const AppOutlineButton({
    required super.textTitle,
    required super.action,
    super.deActivate,
    super.key,
    super.fullWidth,
    bool super.showLoading = false,
    super.child,
    super.isOutlined = true,
  }) : super(
         color: AppColors.white,
         loadingColor: AppColors.appPrimaryColor,
         backgroundColor: Colors.white,
       );
}

class AppPrimaryButton extends AppButton {
  const AppPrimaryButton({
    required super.textTitle,
    required super.action,
    super.deActivate,
    super.key,
    super.fullWidth,
    bool super.showLoading = false,
    super.child,
  }) : super(
         color: AppColors.white,
         backgroundColor: AppColors.appPrimaryColor,
       );
}

class AppButton extends StatelessWidget {
  const AppButton({
    required this.textTitle,
    required this.action,
    this.deActivate,
    super.key,
    this.fullWidth = true,
    this.showLoading,
    this.color,
    this.backgroundColor,
    this.loadingColor,
    this.child,
    this.isOutlined = false,
  });
  final String textTitle;
  final bool fullWidth;
  final bool? showLoading;
  final bool? deActivate;
  final Color? color, backgroundColor, loadingColor;
  final VoidCallback action;
  final Widget? child;
  final bool? isOutlined;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Insets.dim_50.h,
      width: fullWidth ? double.maxFinite : null,
      child: ElevatedButton(
        key: key,
        style: Theme.of(context).elevatedButtonTheme.style?.copyWith(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: Corners.xsBorder,
              side: BorderSide(
                color: isOutlined == true
                    ? AppColors.colorFromHex('#C7CACE')
                    : deActivate == true
                    ? AppColors.colorFromHex('#C7CACE')
                    : backgroundColor ?? AppColors.white,
                width: isOutlined == true ? 1 : 0.5,
              ),
            ),
          ),
          backgroundColor: deActivate == true
              ? WidgetStateProperty.all<Color>(Colors.grey.shade300)
              : backgroundColor != null
              ? WidgetStateProperty.all<Color>(backgroundColor!)
              : WidgetStateProperty.all<Color>(AppColors.appPrimaryColor),
        ),
        onPressed: showLoading == true || deActivate == true ? null : action,
        child: showLoading == true
            ? Text(
                textTitle,
                style: context.textTheme.bodyMedium!.copyWith(
                  color: deActivate == true
                      ? Colors.white
                      : isOutlined == true
                      ? AppColors.appPrimaryColor
                      : color ?? Colors.white,
                  fontSize: Insets.dim_16.sp,
                ),
              )
            : child ??
                  Text(
                    textTitle,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: deActivate == true
                          ? Colors.white
                          : isOutlined == true
                          ? AppColors.colorFromHex('#4B5462')
                          : color ?? Colors.white,
                      fontSize: Insets.dim_16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
      ),
    );
  }
}
