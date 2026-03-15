part of '../timer_form.dart';

class _StartTimerBody extends ConsumerWidget {
  const _StartTimerBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final categoriesData = ref.watch(CommonProvider.categoriesProvider);

    if (!categoriesData.hasValue) return Center(child: AppLoader());
    final categories = categoriesData.value!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
          child: Text('Чем вы сейчас занимаетесь?', style: theme.styleParagraph1Medium),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(30, 0, 30, 30),
            itemCount: categories.length,
            separatorBuilder: (context, index) => const SizedBox(height: 7),
            itemBuilder: (context, index) {
              final item = categories.values.elementAt(index);
              return _CategoryCard(item: item);
            },
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends ConsumerWidget {
  final TimerTypeCategory item;
  const _CategoryCard({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final types = ref.watch(CommonProvider.typesProvider.notifier).getTypesByCategory(item);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.name, style: theme.styleInfoMedium),
        const SizedBox(height: 7),
        Wrap(
          spacing: 7,
          runSpacing: 7,
          children: types
              .map(
                (e) => _Chip(
                  key: ValueKey(e),
                  label: e.name,
                  color: Color.alphaBlend(e.color, theme.colorText),
                  textColor: theme.colorBackground,
                  onTap: () {
                    ref.read(CommonProvider.timersProvider.notifier).start(e);
                  },
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _Chip extends ConsumerWidget {
  final String label;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;
  const _Chip({required this.textColor, required this.onTap, required this.label, required this.color, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    return AppSingleGesture(
      onTap: onTap,
      builder: (context, state) {
        return DecoratedBox(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: color),
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 5, horizontal: 10),
            child: Text(label, style: theme.styleParagraph2Medium.copyWith(color: textColor)),
          ),
        );
      },
    );
  }
}
