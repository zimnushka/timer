part of '../first_open_view.dart';

class _CategoriesList extends ConsumerWidget {
  const _CategoriesList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(firstOpenProvider);
    final theme = ref.watch(CommonProvider.themeProvider);

    if (state.categories.isEmpty) return _EmptyCategoriesState();
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: state.categories.map((e) {
              return _Chip(
                textColor: theme.colorText,
                key: ValueKey(e),
                label: e.name,
                color: theme.colorCard,
                onTap: () {
                  ref.read(firstOpenProvider.notifier).deleteCategory(e);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 10),

          Row(mainAxisAlignment: MainAxisAlignment.start, children: [_AddCategoryButton()]),
        ],
      ),
    );
  }
}

class _EmptyCategoriesState extends ConsumerWidget {
  const _EmptyCategoriesState();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 30),
          Text('Все категории удалены (', style: theme.styleParagraph2Medium),
          const SizedBox(height: 5),
          Text('Добавьте категории чтобы продолжить', style: theme.styleParagraph2Exp),
          const SizedBox(height: 15),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [_AddCategoryButton()]),
        ],
      ),
    );
  }
}
