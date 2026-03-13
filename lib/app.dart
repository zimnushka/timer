import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(CommonProvider.routerProvider);
    return MaterialApp.router(debugShowCheckedModeBanner: false, routerConfig: router);
  }
}
