part of '../home.dart';

class _TimerCard extends ConsumerWidget {
  const _TimerCard({required this.item});
  final TimerData item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final type = ref.read(CommonProvider.typesProvider.notifier).getTypeByName(item.typeName);
    final stopTime = item.stopTime;
    final rangeText = '${DateFormat('HH:mm').format(item.startTime)}${stopTime == null ? '' : ' - ${DateFormat('HH:mm').format(stopTime)}'}';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.duration?.toFormattingText() ?? 'тикает', style: theme.styleHeader),
              if (type != null)
                DecoratedBox(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Color.alphaBlend(type.color, theme.colorText)),
                  child: Padding(
                    padding: EdgeInsetsGeometry.symmetric(vertical: 5, horizontal: 10),
                    child: Text(type.name, style: theme.styleInfoMedium.copyWith(color: theme.colorBackground)),
                  ),
                ),
            ],
          ),

          const Spacer(),
          Text(rangeText, style: theme.styleParagraph2Exp),
        ],
      ),
    );
  }
}
