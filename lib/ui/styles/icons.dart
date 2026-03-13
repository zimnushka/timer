import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:vector_graphics/vector_graphics.dart';

class AppIcon extends ConsumerWidget {
  final AppIcons icons;
  final double width;
  final double height;
  final Color? color;

  const AppIcon(this.icons, {this.height = 15, this.width = 15, this.color, super.key});

  Widget _errorIcon(WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    return ColoredBox(
      color: theme.colorError,
      child: SizedBox(width: width, height: height),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(CommonProvider.themeProvider);
    switch (icons.format) {
      case AssetsFormat.vec:
        if (icons.path == null) return _errorIcon(ref);
        return VectorGraphic(
          loader: AssetBytesLoader('assets/icons/${icons.path}.svg.vec'.toLowerCase()),
          height: height,
          width: width,
          colorFilter: ColorFilter.mode(color ?? theme.colorText, BlendMode.srcIn),
        );

      case AssetsFormat.png:
        if (icons.path == null) return _errorIcon(ref);
        return Image.asset(
          'assets/icons/${icons.path}.png',
          height: height,
          width: width,
          color: color ?? theme.colorText,
          colorBlendMode: BlendMode.srcIn,
        );
      case AssetsFormat.data:
        if (icons.data == null) return _errorIcon(ref);
        return Icon(icons.data, size: width, color: color);
    }
  }
}

enum AppIcons {
  add(data: Icons.add, format: AssetsFormat.data),
  check(data: Icons.check, format: AssetsFormat.data),
  close(data: Icons.close, format: AssetsFormat.data);

  const AppIcons({this.path, this.data, required this.format});

  final String? path;
  final IconData? data;
  final AssetsFormat format;
}

enum AssetsFormat { vec, png, data }
