import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:timer/di/notifiers/app_theme_notifier.dart';
import 'package:timer/di/notifiers/categories_notifier.dart';
import 'package:timer/di/notifiers/timer_notifier.dart';
import 'package:timer/di/notifiers/types_notifier.dart';
import 'package:timer/repositories/local/local_repository.dart';
import 'package:timer/ui/screens/home/home.dart';
import 'package:timer/ui/widgets/listeners/start_listener.dart';

Page _pageBuilder(BuildContext context, GoRouterState state, Widget child) {
  return MaterialPage(
    key: state.pageKey,
    child: StartListener(child: child),
  );
}

abstract class CommonProvider {
  static final localRepositoryProvider = Provider((ref) => LocalRepository());
  static final themeProvider = NotifierProvider(AppThemeNotifier.new);
  static final timersProvider = AsyncNotifierProvider(TimersNotifier.new);
  static final typesProvider = AsyncNotifierProvider(TypesNotifier.new);
  static final categoriesProvider = AsyncNotifierProvider(CategoriesNotifier.new);
  static final routerProvider = Provider(
    (ref) => GoRouter(
      initialLocation: '/',
      routes: [GoRoute(path: '/', pageBuilder: (context, state) => _pageBuilder(context, state, HomeView()))],
    ),
  );
}
