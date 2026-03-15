part of '../home.dart';

class _TypeCard extends ConsumerWidget {
  const _TypeCard({required this.duration, required this.typeName});
  final String typeName;
  final Duration duration;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final type = ref.read(CommonProvider.typesProvider.notifier).getTypeByName(typeName);
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Color.alphaBlend(type?.color ?? theme.colorCard, theme.colorText)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(typeName, style: theme.styleParagraph2Exp.copyWith(color: theme.colorBackground)),
            Text(duration.toFormattingText(), style: theme.styleParagraph1Medium.copyWith(color: theme.colorBackground)),
          ],
        ),
      ),
    );
  }
}
