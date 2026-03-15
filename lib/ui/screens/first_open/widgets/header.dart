part of '../first_open_view.dart';

class _Header extends ConsumerWidget {
  const _Header();

  TextSpan coloredText(String value, AppTheme theme) {
    return TextSpan(
      style: theme.styleParagraph2Exp.copyWith(
        color: Color.alphaBlend(Color(value.hashCode * DateTime.now().toIso8601String().hashCode), theme.colorText),
      ),
      text: value,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final state = ref.watch(firstOpenProvider);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Добро пожаловать', style: theme.styleHeader),
        const SizedBox(height: 10),
        if (state.isCategoriesStep) ...[
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  style: theme.styleParagraph2Medium.copyWith(color: theme.colorText),
                  text: 'Cоздайте свои ',
                ),
                TextSpan(
                  style: theme.styleParagraph2Medium.copyWith(color: theme.colorAccent),
                  text: 'категории',
                ),
                TextSpan(
                  style: theme.styleParagraph2Medium.copyWith(color: theme.colorText),
                  text: ' и ',
                ),
                TextSpan(
                  style: theme.styleParagraph2Medium.copyWith(color: theme.colorAccent),
                  text: 'типы',
                ),
                TextSpan(
                  style: theme.styleParagraph2Medium.copyWith(color: theme.colorText),
                  text: ' действий',
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  style: theme.styleParagraph2Exp.copyWith(color: theme.colorText),
                  text: 'Мы сделали подборку часто используемых ',
                ),
                TextSpan(
                  style: theme.styleParagraph2Exp.copyWith(color: theme.colorAccent),
                  text: 'категорий',
                ),
                TextSpan(
                  style: theme.styleParagraph2Exp.copyWith(color: theme.colorText),
                  text: ', они нужны для разделения и быстрого поиска ',
                ),
                TextSpan(
                  style: theme.styleParagraph2Exp.copyWith(color: theme.colorAccent),
                  text: 'типов',
                ),
                TextSpan(
                  style: theme.styleParagraph2Exp.copyWith(color: theme.colorText),
                  text: ', а уже сами типы и будут отображаться в статистике.',
                ),
              ],
            ),
          ),
        ] else ...[
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  style: theme.styleParagraph2Exp.copyWith(color: theme.colorText),
                  text: 'Добавьте ',
                ),
                TextSpan(
                  style: theme.styleParagraph2Exp.copyWith(color: theme.colorAccent),
                  text: 'типы',
                ),
                TextSpan(
                  style: theme.styleParagraph2Exp.copyWith(color: theme.colorText),
                  text: ' действий, которыми вы занимаетесь в течении дня и распределите их между',
                ),
                TextSpan(
                  style: theme.styleParagraph2Exp.copyWith(color: theme.colorAccent),
                  text: ' категориями.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          RichText(text: TextSpan(children: [...('Цвета можно будет поменять потом.').split(' ').map((e) => coloredText('$e ', theme))])),
        ],
      ],
    );
  }
}
