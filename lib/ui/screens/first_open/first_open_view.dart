import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/domain/models/timer_type_category.dart';
import 'package:timer/ui/screens/first_open/first_open_notifier.dart';
import 'package:timer/ui/styles/icons.dart';
import 'package:timer/ui/styles/theme_provider.dart';
import 'package:timer/ui/widgets/buttons/button.dart';
import 'package:timer/ui/widgets/gesture.dart';
import 'package:timer/ui/widgets/loader.dart';
import 'package:timer/ui/widgets/modals/base_modal.dart';
import 'package:timer/ui/widgets/modals/input_modal.dart';

part 'widgets/buttons.dart';
part 'widgets/categories_view.dart';
part 'widgets/header.dart';
part 'widgets/types_view.dart';

class FirstOpenView extends ConsumerWidget {
  const FirstOpenView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    final state = ref.watch(firstOpenProvider);

    return Scaffold(
      backgroundColor: theme.colorBackground,
      body: state.isLoading
          ? Center(child: AppLoader())
          : SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20), child: _Header()),
                  Expanded(child: state.isCategoriesStep ? _CategoriesList() : _TypesView()),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20), child: _Buttons()),
                ],
              ),
            ),
    );
  }
}
