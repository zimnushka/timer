import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/domain/models/timer_type.dart';
import 'package:timer/ui/screens/first_open/first_open_view.dart';
import 'package:timer/ui/widgets/error_view.dart';
import 'package:timer/ui/widgets/loader.dart';

class StartListener extends ConsumerWidget {
  final Widget child;
  const StartListener({required this.child, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final types = ref.watch(CommonProvider.typesProvider);

    switch (types) {
      case AsyncLoading<Map<String, TimerType>>():
        return Center(child: AppLoader());
      case AsyncError<Map<String, TimerType>>():
        return AppErrorView(error: types.error.toString());
      case AsyncData<Map<String, TimerType>>():
        if (types.value.isEmpty) return FirstOpenView();
        return child;
    }
  }
}
