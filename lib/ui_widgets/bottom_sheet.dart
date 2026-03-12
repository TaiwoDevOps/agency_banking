import 'dart:io';
import 'package:agency_banking/functional_util/extensions/extensions.dart';
import 'package:agency_banking/ui_widgets/animated_entrance.dart';
import 'package:agency_banking/ui_widgets/constants/constants.dart';
import 'package:agency_banking/ui_widgets/constants/numbers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomSheetHelper {
  BottomSheetHelper._();

  static const double _kDefaultInitialChildSize = 0.6;
  static const double _kMinChildSize = 0.3;
  static const double _kMaxChildSize = 0.95;

  static Future<T?> showWithHeader<T>({
    required BuildContext context,
    required Widget child,
    String? title,
    Widget? leading,
    List<Widget>? actions,
    bool showDragHandle = true,
    bool showCloseButton = true,
    bool expandable = false,
    bool useBottomSafeArea = true,
    BottomSheetConfig? config,
  }) {
    final cfg = config ?? BottomSheetConfig();
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: cfg.isDismissible,
      enableDrag: cfg.enableDrag,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      useRootNavigator: true,
      builder: (context) {
        return _GenericSheetWrapper(
          config: cfg,
          expandable: expandable,
          showDragHandle: showDragHandle,
          header:
              (title != null ||
                  leading != null ||
                  actions != null ||
                  showCloseButton)
              ? _buildHeader(
                  context: context,
                  title: title,
                  leading: leading,
                  actions: actions,
                  showCloseButton: showCloseButton,
                )
              : null,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: useBottomSafeArea
                  ? _safeContentPadding(context)
                  : EdgeInsets.zero,
              child: child.withEntrance(EntrancePresets.bottomSheet),
            );
          },
        );
      },
    );
  }

  static void close<T>(BuildContext context, [T? result]) {
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop(result);
    } else {
      Navigator.of(context).pop(result);
    }
  }

  static EdgeInsets _safeContentPadding(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final keyboardHeight = mediaQuery.viewInsets.bottom;
    final navBarHeight = Platform.isIOS
        ? kBottomNavigationBarHeight - 12.h
        : mediaQuery.viewPadding.bottom;

    final bottomPadding = keyboardHeight > 0 ? keyboardHeight : navBarHeight;
    return EdgeInsets.only(bottom: bottomPadding + 16.h);
  }

  static Widget _buildDragHandle() => Center(
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.grey[400],
        borderRadius: BorderRadius.circular(2),
      ),
    ),
  );

  static Widget _buildHeader({
    required BuildContext context,
    String? title,
    Widget? leading,
    List<Widget>? actions,
    bool showCloseButton = true,
  }) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (leading != null)
          Padding(padding: const EdgeInsets.only(left: 16), child: leading),
        if (title != null)
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ).copyWith(top: 16.h),
              child: Text(
                title,
                style: context.textTheme.bodyMedium!.copyWith(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  color: AppColors.black.withValues(alpha: .88),
                ),
                textAlign: TextAlign.start,
              ),
            ),
          ),
        if (actions != null)
          ...actions
        else if (showCloseButton) ...[
          const Spacer(),
          const XBox(Insets.dim_16),
        ] else
          const SizedBox(width: 48),
      ],
    ),
  );
}

class _GenericSheetWrapper extends StatefulWidget {
  const _GenericSheetWrapper({
    required this.config,
    required this.builder,
    this.header,
    this.showDragHandle = true,
    this.expandable = false,
  });
  final BottomSheetConfig config;
  final Widget Function(BuildContext, ScrollController) builder;
  final Widget? header;
  final bool showDragHandle;
  final bool expandable;

  @override
  State<_GenericSheetWrapper> createState() => _GenericSheetWrapperState();
}

class _GenericSheetWrapperState extends State<_GenericSheetWrapper> {
  final DraggableScrollableController _dragController =
      DraggableScrollableController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.expandable) {
      final bottomInset = MediaQuery.of(context).viewInsets.bottom;
      if (bottomInset > 100 && _dragController.isAttached) {
        Future.microtask(() {
          if (_dragController.size < BottomSheetHelper._kMaxChildSize) {
            _dragController.animateTo(
              BottomSheetHelper._kMaxChildSize,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
            );
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _dragController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final decoration = BoxDecoration(
      color: widget.config.backgroundColor ?? Colors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
    );

    if (!widget.expandable) {
      return Container(
        decoration: decoration,
        child: SafeArea(
          top: false,
          bottom: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.showDragHandle) BottomSheetHelper._buildDragHandle(),
              if (widget.header != null) widget.header!,
              Flexible(child: widget.builder(context, ScrollController())),
            ],
          ),
        ),
      );
    }

    return DraggableScrollableSheet(
      controller: _dragController,
      initialChildSize: BottomSheetHelper._kDefaultInitialChildSize,
      minChildSize: BottomSheetHelper._kMinChildSize,
      maxChildSize: BottomSheetHelper._kMaxChildSize,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: decoration,
          child: Column(
            children: [
              if (widget.showDragHandle) BottomSheetHelper._buildDragHandle(),
              if (widget.header != null) widget.header!,
              Expanded(child: widget.builder(context, scrollController)),
            ],
          ),
        );
      },
    );
  }
}

class BottomSheetConfig {
  BottomSheetConfig({
    this.isDismissible = true,
    this.enableDrag = true,
    this.backgroundColor = Colors.white,
    this.elevation,
    this.shape,
    this.clipBehavior,
    this.barrierColor,
    this.useSafeArea = false,
    this.routeSettings,
    this.transitionAnimationController,
  });

  final bool isDismissible;
  final bool enableDrag;
  final Color? backgroundColor;
  final double? elevation;
  final ShapeBorder? shape;
  final Clip? clipBehavior;
  final Color? barrierColor;
  final bool useSafeArea;
  final RouteSettings? routeSettings;
  final AnimationController? transitionAnimationController;
}
