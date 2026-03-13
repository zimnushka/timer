import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';

class TimerForm extends ConsumerWidget {
  const TimerForm();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final timerData = ref.watch(CommonProvider.timersProvider);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorCard,
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      child: SizedBox(height: 200, width: double.infinity, child: _StartTimerBody()),
    );
  }
}

class _StartTimerBody extends ConsumerWidget {
  const _StartTimerBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container();
  }
}
