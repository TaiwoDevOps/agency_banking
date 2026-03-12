import 'package:flutter/material.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';

class AppScaffoldWidget extends StatefulWidget {
  const AppScaffoldWidget({
    super.key,
    this.appBar,
    required this.body,
    this.backgroundColor = AppColors.scaffold,
    this.bottomNavigationBar,
    this.usePadding = true,
    this.bottomSheet,
  });
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? bottomSheet;
  final Color? backgroundColor;
  final Widget? bottomNavigationBar;
  final bool usePadding;

  @override
  State<AppScaffoldWidget> createState() => _AppScaffoldWidgetState();
}

class _AppScaffoldWidgetState extends State<AppScaffoldWidget> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: widget.backgroundColor,
        appBar: widget.appBar,
        bottomSheet: widget.bottomSheet,
        body: widget.usePadding
            ? Padding(
                padding: EdgeInsets.only(
                  left: Insets.dim_20,
                  right: Insets.dim_20,
                  top: widget.appBar == null ? Insets.dim_14 : Insets.dim_12,
                ),
                child: widget.body,
              )
            : widget.body,
        bottomNavigationBar: widget.bottomNavigationBar,
      ),
    );
  }
}
