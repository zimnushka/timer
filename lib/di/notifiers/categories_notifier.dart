import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/domain/models/timer_type_category.dart';

class CategoriesNotifier extends AsyncNotifier<Map<String, TimerTypeCategory>> {
  Future<void> _update() async {
    final localRepo = ref.read(CommonProvider.localRepositoryProvider);
    final typesRes = await localRepo.categories.getAll();
    state = AsyncValue.data(Map.fromEntries(typesRes.map((e) => MapEntry(e.name, e))));
  }

  Future<void> add(TimerTypeCategory item) async {
    final localRepo = ref.read(CommonProvider.localRepositoryProvider);
    await localRepo.categories.addCategory(item);
    await _update();
  }

  @override
  Future<Map<String, TimerTypeCategory>> build() async {
    await _update();
    return state.value ?? {};
  }
}
