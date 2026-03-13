import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';

class AppBaseModal extends StatelessWidget {
  const AppBaseModal({this.maxWidth = 480, required this.child, super.key});
  final double maxWidth;
  final Widget child;

  static Future<void> show({required BuildContext context, required AppBaseModal modal}) async {
    await showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Consumer(
          builder: (context, ref, child) {
            final theme = ref.watch(CommonProvider.themeProvider);
            return SingleChildScrollView(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Material(
                  surfaceTintColor: Colors.transparent,
                  color: theme.colorBackground,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 10),
                        DecoratedBox(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: theme.colorCard),
                          child: SizedBox(width: 40, height: 5),
                        ),
                        const SizedBox(height: 10),
                        modal,
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return child;
  }
}
