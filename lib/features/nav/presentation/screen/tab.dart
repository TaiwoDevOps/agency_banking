import 'package:flutter/material.dart';

enum AppTab { home, logout }

extension AppTabUtil on AppTab {
  static AppTab? fromString(String? tabName) {
    switch (tabName) {
      case 'home':
        return AppTab.home;
      case 'logout':
        return AppTab.logout;
      default:
        return AppTab.home;
    }
  }
}

class AppTabScreenData {
  AppTabScreenData({required this.tab, required this.body});

  AppTab tab;
  Widget body;
}
