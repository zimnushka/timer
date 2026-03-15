import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/di/notifiers/timer_notifier.dart';
import 'package:timer/domain/extensions/date_time_ext.dart';
import 'package:timer/domain/extensions/duration_ext.dart';
import 'package:timer/domain/models/timer_data.dart';
import 'package:timer/domain/models/timer_type_category.dart';
import 'package:timer/ui/widgets/buttons/button.dart';
import 'package:timer/ui/widgets/error_view.dart';
import 'package:timer/ui/widgets/gesture.dart';
import 'package:timer/ui/widgets/loader.dart';

part 'widgets/start_timer.dart';
part 'widgets/timer_body.dart';

class TimerForm extends ConsumerWidget {
  const TimerForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final timerState = ref.watch(CommonProvider.timersProvider);

    switch (timerState) {
      case AsyncLoading<TimerNotifierState>():
        return Center(child: AppLoader());
      case AsyncError<TimerNotifierState>():
        return AppErrorView(error: timerState.error.toString());
      case AsyncData<TimerNotifierState>():
        break;
    }

    final currentTimer = timerState.value.currentTimer;
    final typeData = currentTimer == null ? null : ref.read(CommonProvider.typesProvider.notifier).getTypeByName(currentTimer.typeName);

    return DecoratedBox(
      decoration: BoxDecoration(
        boxShadow: [BoxShadow(color: theme.colorText.withValues(alpha: 0.3), spreadRadius: 0.1, blurRadius: 10)],
        color: typeData == null ? theme.colorCard : Color.alphaBlend(typeData.color, theme.colorText),
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      child: SizedBox(
        height: 300,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: currentTimer == null ? _StartTimerBody() : _TimerBody(data: currentTimer),
        ),
      ),
    );
  }
}
