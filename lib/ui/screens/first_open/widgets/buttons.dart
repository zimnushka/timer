part of '../first_open_view.dart';

class _Buttons extends ConsumerWidget {
  const _Buttons();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(firstOpenProvider);

    return Row(
      children: state.isCategoriesStep
          ? [
              const Spacer(),
              AppButton.main(
                isDisable: !state.isCategoryContinueActive,
                text: 'продолжить',
                onTap: () {
                  ref.read(firstOpenProvider.notifier).setStepTypeVeiw(true);
                },
              ),
            ]
          : [
              AppButton.secondary(
                text: 'вернуться',
                onTap: () {
                  ref.read(firstOpenProvider.notifier).setStepTypeVeiw(false);
                },
              ),
              const Spacer(),
              AppButton.main(
                isDisable: !state.isSaveButtonActive,
                text: 'сохранить',
                onTap: () {
                  ref.read(firstOpenProvider.notifier).save();
                },
              ),
            ],
    );
  }
}

class _AddCategoryButton extends ConsumerWidget {
  const _AddCategoryButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppButton.main(
      text: 'добавить',
      onTap: () {
        AppBaseModal.show(
          context: context,
          modal: AppBaseModal(
            child: InputModal(
              hint: 'введите название категории',
              validate: (value) {
                return ref.read(firstOpenProvider.notifier).checkCategoryName(value);
              },
              onSave: (value) {
                ref.read(firstOpenProvider.notifier).addCategory(TimerTypeCategory(name: value));
                Navigator.pop(context);
              },
            ),
          ),
        );
      },
    );
  }
}

class _Chip extends ConsumerStatefulWidget {
  final String label;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;
  const _Chip({required this.textColor, required this.onTap, required this.label, required this.color, super.key});

  @override
  ConsumerState<_Chip> createState() => _CategoryCardState();
}

class _CategoryCardState extends ConsumerState<_Chip> {
  bool isDelete = false;

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(CommonProvider.themeProvider);
    return AnimatedScale(
      onEnd: () {
        widget.onTap();
      },
      scale: isDelete ? 0 : 1,
      curve: Curves.elasticIn,
      duration: Duration(milliseconds: 300),
      child: AppSingleGesture(
        onTap: () {
          isDelete = true;
          setState(() {});
        },
        builder: (context, state) {
          return DecoratedBox(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: widget.color),
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 5, horizontal: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(widget.label, style: theme.styleInfoMedium.copyWith(color: widget.textColor)),
                  const SizedBox(width: 5),
                  AppIcon(AppIcons.close, color: widget.textColor),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
