import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/ui/styles/theme_provider.dart';

class AppThemeNotifier extends Notifier<AppTheme> {
  AppThemeNotifier();

  void setNewTheme(AppTheme value) {
    if (value == state) return;
    _setStatusBar(state);
    state = value;
  }

  void _setStatusBar(AppTheme theme) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarIconBrightness: theme.isDark ? Brightness.light : Brightness.dark,
        systemNavigationBarIconBrightness: theme.isDark ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: Colors.transparent, // navigation bar color
        statusBarColor: Colors.transparent, // status bar color
      ),
    );
  }

  @override
  AppTheme build() {
    final newState = AppTheme();
    _setStatusBar(newState);
    return newState;
  }
}
