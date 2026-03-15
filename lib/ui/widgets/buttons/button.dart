import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/ui/widgets/gesture.dart';
import 'package:timer/ui/widgets/loader.dart';

class AppButton extends ConsumerWidget {
  const AppButton({super.key, required this.builder, required this.onTap, this.isDisable = false, this.isLoading = false, this.semanticId});

  final bool isDisable;
  final Function() onTap;
  final bool isLoading;
  final Widget Function(BuildContext context, WidgetRef ref, AppWidgetState state) builder;
  final String? semanticId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppSingleGesture(
      key: key,
      semanticId: semanticId,
      isDisable: isDisable,
      isLoading: isLoading,
      onTap: isDisable || isLoading ? null : onTap,
      builder: (context, state) => builder(context, ref, state),
    );
  }

  factory AppButton.main({
    Key? key,
    required String text,
    required onTap,
    bool isDisable = false,
    bool isLoading = false,
    BorderRadius radius = const BorderRadius.all(Radius.circular(20)),
    double? width,
    double height = 40,
    EdgeInsets padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
    CrossAxisAlignment buttonsRowAlignment = CrossAxisAlignment.center,
    Widget Function(Color color, AppWidgetState state)? prefix,
    Widget Function(Color color, AppWidgetState state)? suffix,
    String? semanticId,
  }) => AppButton(
    key: key,
    semanticId: semanticId,
    onTap: onTap,
    isDisable: isDisable,
    isLoading: isLoading,
    builder: (context, ref, state) {
      final theme = ref.watch(CommonProvider.themeProvider);
      Color color = theme.colorAccent;

      switch (state) {
        case AppWidgetState.disable:
          color = theme.colorCard;
          break;
        case AppWidgetState.onTap:
        case AppWidgetState.hover:
        case AppWidgetState.focus:
          color = theme.colorAccent;
          break;
        default:
          break;
      }

      return Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(borderRadius: radius, color: color),
        child: Center(
          child: isLoading
              ? AppLoader()
              : Row(
                  crossAxisAlignment: buttonsRowAlignment,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (prefix != null) prefix.call(theme.colorBackground, state),
                    Text(
                      text.toLowerCase(),
                      textAlign: TextAlign.center,
                      style: theme.styleParagraph2Medium.copyWith(color: theme.colorBackground, height: 1),
                    ),
                    if (suffix != null) suffix.call(theme.colorBackground, state),
                  ],
                ),
        ),
      );
    },
  );

  factory AppButton.secondary({
    Key? key,
    required String text,
    required onTap,
    bool isDisable = false,
    bool isLoading = false,
    BorderRadius radius = const BorderRadius.all(Radius.circular(20)),
    double? width,
    double height = 40,
    EdgeInsets padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
    CrossAxisAlignment buttonsRowAlignment = CrossAxisAlignment.center,
    Widget Function(Color color, AppWidgetState state)? prefix,
    Widget Function(Color color, AppWidgetState state)? suffix,
    String? semanticId,
  }) => AppButton(
    key: key,
    semanticId: semanticId,
    onTap: onTap,
    isDisable: isDisable,
    isLoading: isLoading,
    builder: (context, ref, state) {
      final theme = ref.watch(CommonProvider.themeProvider);
      Color color = theme.colorCard;

      switch (state) {
        case AppWidgetState.disable:
          color = theme.colorCard;
          break;
        case AppWidgetState.onTap:
        case AppWidgetState.hover:
        case AppWidgetState.focus:
          color = theme.colorCard;
          break;
        default:
          break;
      }

      return Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(borderRadius: radius, color: color),
        child: Center(
          child: isLoading
              ? AppLoader()
              : Row(
                  crossAxisAlignment: buttonsRowAlignment,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (prefix != null) prefix.call(theme.colorText, state),
                    Text(
                      text.toLowerCase(),
                      textAlign: TextAlign.center,
                      style: theme.styleParagraph2Medium.copyWith(color: theme.colorText, height: 1),
                    ),
                    if (suffix != null) suffix.call(theme.colorText, state),
                  ],
                ),
        ),
      );
    },
  );
}
