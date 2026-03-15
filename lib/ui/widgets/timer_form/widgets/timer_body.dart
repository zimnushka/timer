part of '../timer_form.dart';

class _TimerBody extends ConsumerStatefulWidget {
  final TimerData data;
  const _TimerBody({required this.data});

  @override
  ConsumerState<_TimerBody> createState() => _TimerBodyState();
}

class _TimerBodyState extends ConsumerState<_TimerBody> {
  late final Timer timer;
  Duration time = Duration(seconds: 0);

  void setTime(DateTime timeFrom) {
    time = DateTime.now().asUtc.difference(timeFrom);
    setState(() {});
  }

  void addSecond() {
    time = time + Duration(seconds: 1);
    if (!mounted) {
      timer.cancel();
      return;
    }
    setState(() {});
  }

  @override
  void initState() {
    setTime(widget.data.startTime);
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      addSecond();
    });
    super.initState();
  }

  @override
  void didUpdateWidget(covariant _TimerBody oldWidget) {
    setTime(widget.data.startTime);
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(CommonProvider.themeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.data.typeName, style: theme.styleHeader.copyWith(color: theme.colorBackground)),
          const SizedBox(height: 10),
          Text(time.toFormattingText(), style: theme.styleHeaderBig.copyWith(color: theme.colorBackground)),
          const Spacer(),
          AppButton.secondary(
            text: 'завершить',
            onTap: () {
              ref.read(CommonProvider.timersProvider.notifier).stop();
            },
          ),
        ],
      ),
    );
  }
}
