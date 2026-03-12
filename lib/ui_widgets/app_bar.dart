import 'dart:io';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';

import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.textStyle,
    this.onLeadingPressed,
    this.leading,
    this.actions,
    this.centerTitle,
    this.showLeading = true,
    this.backgroundColor,
    this.appBarTitleColor,
    this.leadingWidth = 56,
    this.useSmallFont = false,
    this.titleWidget,
    this.leadingColor,
    this.bottom,
  });

  final String? title;
  final TextStyle? textStyle;

  final VoidCallback? onLeadingPressed;
  final Widget? leading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? appBarTitleColor;

  final bool? centerTitle;
  final bool showLeading;
  final double? leadingWidth;
  final bool useSmallFont;
  final Widget? titleWidget;
  final Color? leadingColor;
  final PreferredSizeWidget? bottom;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      title: title != null
          ? Text(
              title!,
              style:
                  textStyle ??
                  context.textTheme.titleMedium!.copyWith(
                    color: AppColors.black.withValues(alpha: .88),
                  ),
            )
          : titleWidget ?? const SizedBox.shrink(),
      leading: !showLeading
          ? null
          : leading ??
                IconButton(
                  onPressed: onLeadingPressed ?? () => context.pop(),
                  icon: Icon(
                    Platform.isIOS
                        ? Icons.chevron_left_rounded
                        : Icons.arrow_back,
                    size: Insets.dim_32.sp,
                    color: leadingColor ?? AppColors.black,
                  ),
                  color: AppColors.appPrimaryColor,
                  splashRadius: 30,
                ),
      leadingWidth: leadingWidth,
      actions: [...?actions],
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
    title == null && titleWidget == null ? Insets.dim_34 : Insets.dim_54.h,
  );
}
