import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/domain/extensions/date_time_ext.dart';
import 'package:timer/domain/extensions/duration_ext.dart';
import 'package:timer/domain/models/timer_data.dart';
import 'package:timer/ui/screens/home/home_notifier.dart';
import 'package:timer/ui/widgets/timer_form/timer_form.dart';

part 'widgets/header.dart';
part 'widgets/timers_list.dart';
part 'widgets/types_grid.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final state = ref.watch(homeProvider);

    final dateData = state.dataByDates[state.selectedDate] ?? HomeDataByDate(timers: [], typesDuration: {});

    return Scaffold(
      backgroundColor: theme.colorBackground,
      body: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final expandedHeight = constraints.maxHeight * 0.5;
                return CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      pinned: true,
                      surfaceTintColor: Colors.transparent,
                      backgroundColor: theme.colorBackground,
                      expandedHeight: expandedHeight,
                      collapsedHeight: 100,
                      flexibleSpace: _Header(),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      sliver: SliverGrid.builder(
                        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          mainAxisExtent: 70,
                          maxCrossAxisExtent: 200,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                        ),
                        itemCount: dateData.typesDuration.length,
                        itemBuilder: (context, index) {
                          final entry = dateData.typesDuration.entries.elementAt(index);
                          return _TypeCard(typeName: entry.key, duration: entry.value);
                        },
                      ),
                    ),
                    SliverList.separated(
                      itemCount: dateData.timers.length,
                      separatorBuilder: (context, index) => ColoredBox(
                        color: theme.colorCard,
                        child: SizedBox(width: double.infinity, height: 1),
                      ),
                      itemBuilder: (context, index) {
                        final item = dateData.timers.elementAt(index);
                        return _TimerCard(item: item);
                      },
                    ),
                  ],
                );
              },
            ),
          ),
          TimerForm(),
        ],
      ),
    );
  }
}
