import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/ui/widgets/timer_form/timer_form.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: theme.colorBackground,
        body: Column(
          children: [
            SafeArea(
              bottom: false,
              child: TabBar(
                tabs: [
                  Tab(text: 'главная'),
                  Tab(text: 'категории и типы'),
                ],
              ),
            ),
            Expanded(child: TabBarView(children: [SizedBox(), SizedBox()])),
            TimerForm(),
          ],
        ),
      ),
    );
  }
}
