part of '../home.dart';

class _Header extends ConsumerStatefulWidget {
  const _Header();

  @override
  ConsumerState<_Header> createState() => _HeaderState();
}

class _HeaderState extends ConsumerState<_Header> {
  final pageController = PageController(viewportFraction: 0.4);

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final state = ref.watch(homeProvider);

    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: SweepGradient(center: Alignment.topLeft, colors: [theme.colorAccent, theme.colorCard, theme.colorAccent]),
        ),

        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: PageView.builder(
              onPageChanged: (value) {
                ref.read(homeProvider.notifier).selecteDate(state.dataByDates.keys.elementAt(value));
              },
              controller: pageController,
              reverse: true,
              itemCount: state.dataByDates.keys.length,
              itemBuilder: (context, index) {
                final date = state.dataByDates.keys.elementAt(index);
                final timers = state.dataByDates[date]?.timers;
                return _DayChart(date: date, timers: timers ?? []);
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _DayChart extends ConsumerWidget {
  const _DayChart({required this.date, required this.timers});
  final DateTime date;
  final List<TimerData> timers;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const maxExpanded = 12 * 60;
    const currentTimerExpanded = 1;
    int freeTimeExpanded = maxExpanded;
    for (var timer in timers) {
      freeTimeExpanded -= timer.duration?.inMinutes ?? currentTimerExpanded;
    }
    if (freeTimeExpanded < 0) {
      freeTimeExpanded = 0;
    }

    final theme = ref.watch(CommonProvider.themeProvider);
    String dateText = DateFormat('dd MMM', 'ru').format(date).replaceAll('.', '');
    if (date.isAtSameMomentAs(DateTime.now().toUtc().dateOnly)) {
      dateText = 'сегодня';
    } else if (date.isAtSameMomentAs(DateTime.now().toUtc().add(Duration(days: -1)).dateOnly)) {
      dateText = 'вчера';
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(flex: freeTimeExpanded, child: SizedBox()),
        ...timers.map((timer) {
          final type = ref.read(CommonProvider.typesProvider.notifier).getTypeByName(timer.typeName);
          return Expanded(
            flex: timer.duration?.inMinutes == 0 ? currentTimerExpanded : timer.duration?.inMinutes ?? currentTimerExpanded,

            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 40),
              child: ColoredBox(
                color: type?.color ?? theme.colorCard,
                child: SizedBox(height: double.infinity, width: double.infinity),
              ),
            ),
          );
        }),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(dateText.toUpperCase(), style: theme.styleParagraph2Medium.copyWith(color: theme.colorBackground)),
        ),
      ],
    );
  }
}
