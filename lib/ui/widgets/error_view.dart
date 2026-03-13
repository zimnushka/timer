import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';

class AppErrorView extends ConsumerWidget {
  final String? error;

  const AppErrorView({this.error, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    return Scaffold(
      backgroundColor: theme.colorBackground,
      body: Center(child: Text(error ?? 'упс, что то пошло не так')),
    );
  }
}
