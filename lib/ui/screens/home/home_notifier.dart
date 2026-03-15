import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:timer/di/common_provider.dart';
import 'package:timer/di/notifiers/timer_notifier.dart';
import 'package:timer/domain/extensions/date_time_ext.dart';
import 'package:timer/domain/models/timer_data.dart';

final homeProvider = NotifierProvider<HomeNotifier, HomeState>(isAutoDispose: true, HomeNotifier.new);

class HomeDataByDate extends Equatable {
  final List<TimerData> timers;
  final Map<String, Duration> typesDuration;

  const HomeDataByDate({required this.timers, required this.typesDuration});

  @override
  List<Object?> get props => [timers, typesDuration];
}

class HomeState extends Equatable {
  final Map<DateTime, HomeDataByDate> dataByDates;
  final DateTime selectedDate;

  const HomeState({required this.dataByDates, required this.selectedDate});

  @override
  List<Object?> get props => [dataByDates, selectedDate];
}

class HomeNotifier extends Notifier<HomeState> {
  HomeNotifier();

  void selecteDate(DateTime date) {
    final newDate = date.asUtc.dateOnly;
    if (newDate == state.selectedDate) return;
    state = HomeState(selectedDate: newDate, dataByDates: state.dataByDates);
  }

  @override
  build() {
    final timerState = ref.watch(CommonProvider.timersProvider);
    Map<DateTime, HomeDataByDate> items = {};

    switch (timerState) {
      case AsyncLoading<TimerNotifierState>():
      case AsyncError<TimerNotifierState>():
        items = {};
        break;
      case AsyncData<TimerNotifierState>():
        final timers = timerState.value.timers..sort((a, b) => b.startTime.compareTo(a.startTime));
        for (var val in timers) {
          final date = val.startTime.dateOnly;
          final dateItem = items[date] ?? HomeDataByDate(timers: [], typesDuration: {});
          final types = dateItem.typesDuration;
          types[val.typeName] = (types[val.typeName] ?? Duration()) + (val.duration ?? Duration());
          items[date] = HomeDataByDate(timers: [...dateItem.timers, val], typesDuration: {...types});
        }
        break;
    }

    return HomeState(dataByDates: items, selectedDate: DateTime.now().asUtc.dateOnly);
  }
}
