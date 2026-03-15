import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/domain/extensions/date_time_ext.dart';
import 'package:timer/domain/models/timer_data.dart';
import 'package:timer/domain/models/timer_type.dart';

class TimerNotifierState extends Equatable {
  final List<TimerData> timers;
  late final TimerData? currentTimer;

  TimerNotifierState({required this.timers}) {
    final index = timers.indexWhere((e) => e.stopTime == null);
    currentTimer = index == -1 ? null : timers[index];
  }

  @override
  List<Object?> get props => [timers];
}

class TimersNotifier extends AsyncNotifier<TimerNotifierState> {
  Future<void> _update() async {
    final localRepo = ref.read(CommonProvider.localRepositoryProvider);
    state = AsyncValue.data(TimerNotifierState(timers: await localRepo.timers.getAll()));
  }

  Future<void> start(TimerType type) async {
    final hasTimer = state.value?.currentTimer != null;
    if (hasTimer) return;

    final localRepo = ref.read(CommonProvider.localRepositoryProvider);
    await localRepo.timers.addTimer(TimerData(startTime: DateTime.now().asUtc, typeName: type.name));
    await _update();
  }

  Future<void> stop() async {
    final currentTimer = state.value?.currentTimer;
    if (currentTimer == null) return;

    final localRepo = ref.read(CommonProvider.localRepositoryProvider);
    await localRepo.timers.stopTimer(currentTimer, DateTime.now().asUtc);
    await _update();
  }

  @override
  Future<TimerNotifierState> build() async {
    await _update();
    return state.value ?? TimerNotifierState(timers: []);
  }
}
