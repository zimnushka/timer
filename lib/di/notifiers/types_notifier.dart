import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/domain/models/timer_type.dart';
import 'package:timer/domain/models/timer_type_category.dart';

class TypesNotifier extends AsyncNotifier<Map<String, TimerType>> {
  Future<void> _update() async {
    final localRepo = ref.read(CommonProvider.localRepositoryProvider);
    final typesRes = await localRepo.types.getAll();
    state = AsyncValue.data(Map.fromEntries(typesRes.map((e) => MapEntry(e.name, e))));
  }

  Set<TimerType> getTypesByCategory(TimerTypeCategory category) {
    switch (state) {
      case AsyncData<Map<String, TimerType>>():
        return state.value?.values.where((e) => e.categoryName == category.name).toSet() ?? {};
      case AsyncLoading<Map<String, TimerType>>():
      case AsyncError<Map<String, TimerType>>():
        return {};
    }
  }

  TimerType? getTypeByName(String name) {
    switch (state) {
      case AsyncData<Map<String, TimerType>>():
        return state.value?[name];
      case AsyncLoading<Map<String, TimerType>>():
      case AsyncError<Map<String, TimerType>>():
        return null;
    }
  }

  Future<void> add(TimerType item) async {
    final localRepo = ref.read(CommonProvider.localRepositoryProvider);
    await localRepo.types.addType(item);
    await _update();
  }

  @override
  Future<Map<String, TimerType>> build() async {
    await _update();
    return state.value ?? {};
  }
}
