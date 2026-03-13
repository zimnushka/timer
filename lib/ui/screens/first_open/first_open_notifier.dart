import 'package:equatable/equatable.dart';
import 'package:flutter/animation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/domain/models/timer_type.dart';

import 'package:timer/domain/models/timer_type_category.dart';

final firstOpenProvider = NotifierProvider<FirstOpenNotifier, FirstOpenState>(isAutoDispose: true, FirstOpenNotifier.new);

class FirstOpenState extends Equatable {
  final bool isLoading;
  final bool isCategoriesStep;
  final Set<TimerTypeCategory> categories;
  final Set<TimerType> types;

  bool get isSaveButtonActive => types.isNotEmpty;
  bool get isCategoryContinueActive => categories.isNotEmpty;

  const FirstOpenState({required this.isCategoriesStep, required this.categories, required this.types, required this.isLoading});

  @override
  List<Object?> get props => [isCategoriesStep, categories, types, isLoading];

  FirstOpenState copyWith({bool? isCategoriesStep, bool? isLoading, Set<TimerTypeCategory>? categories, Set<TimerType>? types}) {
    return FirstOpenState(
      isCategoriesStep: isCategoriesStep ?? this.isCategoriesStep,
      isLoading: isLoading ?? this.isLoading,
      categories: categories ?? this.categories,
      types: types ?? this.types,
    );
  }
}

class FirstOpenNotifier extends Notifier<FirstOpenState> {
  FirstOpenNotifier();

  @override
  build() {
    return FirstOpenState(
      isCategoriesStep: true,
      categories: {
        TimerTypeCategory(name: 'работа'),
        TimerTypeCategory(name: 'учеба'),
        TimerTypeCategory(name: 'отдых'),
      },
      types: {},
      isLoading: false,
    );
  }

  Set<TimerType> getTypesByCategories(TimerTypeCategory category) {
    return state.types.where((e) => e.categoryName == category.name).toSet();
  }

  String? checkCategoryName(String value) {
    final isHasEqualName = state.categories.any((e) => e.name == value);
    if (isHasEqualName) return 'такая категория уже есть';
    return null;
  }

  String? checkTypeName(String value) {
    final isHasEqualName = state.types.any((e) => e.name == value);
    if (isHasEqualName) return 'такой тип уже есть';
    return null;
  }

  void setStepTypeVeiw(bool isTypeView) {
    final isCategoriesStep = !isTypeView;
    if (isCategoriesStep == state.isCategoriesStep) return;
    state = state.copyWith(isCategoriesStep: isCategoriesStep);
  }

  void deleteCategory(TimerTypeCategory item) {
    final values = {...state.categories};
    values.remove(item);
    state = state.copyWith(categories: {...values});
  }

  void addCategory(TimerTypeCategory item) {
    final values = {...state.categories};
    values.add(item);
    state = state.copyWith(categories: {...values});
  }

  void deleteType(TimerType item) {
    final values = {...state.types};
    values.remove(item);
    state = state.copyWith(types: {...values});
  }

  void addType(TimerTypeCategory category, String value) {
    final type = TimerType(categoryName: category.name, color: Color(value.hashCode * DateTime.now().toIso8601String().hashCode), name: value);
    final values = {...state.types};
    values.add(type);
    state = state.copyWith(types: {...values});
  }

  Future<void> save() async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true);
    final categoriesProvider = ref.read(CommonProvider.categoriesProvider.notifier);
    for (final item in state.categories) {
      await categoriesProvider.add(item);
    }
    final typesProvider = ref.read(CommonProvider.typesProvider.notifier);
    for (final item in state.types) {
      typesProvider.add(item);
    }
    state = state.copyWith(isLoading: false);
  }
}
