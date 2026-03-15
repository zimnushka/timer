part of '../first_open_view.dart';

class _TypesView extends ConsumerWidget {
  const _TypesView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(firstOpenProvider);
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      itemCount: state.categories.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = state.categories.elementAt(index);
        return _CategoryTypesCard(key: ValueKey(item), item: item);
      },
    );
  }
}

class _CategoryTypesCard extends ConsumerWidget {
  final TimerTypeCategory item;
  const _CategoryTypesCard({required this.item, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final types = ref.watch(firstOpenProvider.notifier).getTypesByCategories(item);
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: theme.colorCard),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(item.name, style: theme.styleParagraph2Medium),
                const Spacer(),
                AppSingleGesture(
                  onTap: () {
                    AppBaseModal.show(
                      context: context,
                      modal: AppBaseModal(
                        child: InputModal(
                          hint: 'введите название типа',
                          validate: (value) {
                            return ref.read(firstOpenProvider.notifier).checkTypeName(value);
                          },
                          onSave: (value) {
                            ref.read(firstOpenProvider.notifier).addType(item, value);
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    );
                  },
                  builder: (context, state) {
                    return DecoratedBox(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: theme.colorAccent),
                      child: SizedBox(width: 60, height: 30, child: AppIcon(AppIcons.add, color: theme.colorCard)),
                    );
                  },
                ),
              ],
            ),

            if (types.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: types.map((e) {
                    return _Chip(
                      key: ValueKey(e),
                      label: e.name,
                      color: Color.alphaBlend(e.color, theme.colorText),
                      textColor: theme.colorBackground,
                      onTap: () {
                        ref.read(firstOpenProvider.notifier).deleteType(e);
                      },
                    );
                  }).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
