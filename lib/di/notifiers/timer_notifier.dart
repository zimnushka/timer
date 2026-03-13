import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/domain/models/timer_data.dart';

class TimersNotifier extends AsyncNotifier<List<TimerData>> {
  Future<void> _update() async {
    final localRepo = ref.read(CommonProvider.localRepositoryProvider);
    state = AsyncValue.data(await localRepo.timers.getAll());
  }

  Future<void> add(TimerData item) async {
    final localRepo = ref.read(CommonProvider.localRepositoryProvider);
    await localRepo.timers.addTimer(item);
    await _update();
  }

  @override
  Future<List<TimerData>> build() async {
    await _update();
    return state.value ?? [];
  }
}
