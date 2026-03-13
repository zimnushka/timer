import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

enum AppWidgetState { normal, disable, hover, focus, onTap, loading }

enum AppWidgetType { button, input, link, checkbox, radioButton, bubble, inputMultiSelect, inputMultiSelectItem, inputMultiSelectToken, toggle, tabs }

class AppGesture extends StatefulWidget {
  const AppGesture({
    required this.builder,
    this.onHover,
    this.onFocus,
    this.onTap,
    this.focusNode,
    this.isDisable = false,
    this.isLoading = false,
    this.type = AppWidgetType.button,
    this.semanticId,
    super.key,
  });

  final bool isLoading;
  final bool isDisable;
  final VoidCallback? onTap;
  final void Function(bool isHover)? onHover;
  final void Function(bool isFocus)? onFocus;
  final FocusNode? focusNode;
  final AppWidgetType type;
  final String? semanticId;
  final Widget Function(List<AppWidgetState> currStates) builder;

  @override
  State<AppGesture> createState() => _AppGestureState();
}

class _AppGestureState extends State<AppGesture> {
  final _controller = StreamController<List<AppWidgetState>>();

  bool get isDesktop => kIsWeb || Platform.isLinux || Platform.isMacOS || Platform.isWindows || Platform.isFuchsia;

  bool isHover = false;
  bool isFocus = false;
  bool isTap = false;

  List<AppWidgetState> getStates() {
    final states = [
      if (widget.isLoading) AppWidgetState.loading,
      if (widget.isDisable) AppWidgetState.disable,
      if (isHover && isDesktop) AppWidgetState.hover,
      if (isFocus) AppWidgetState.focus,
      if (isTap && isDesktop) AppWidgetState.onTap,
    ];
    return states.isEmpty ? [AppWidgetState.normal] : states;
  }

  void updateStates() {
    if (!_controller.isClosed) {
      _controller.add(getStates());
    }
  }

  @override
  void didUpdateWidget(covariant AppGesture oldWidget) {
    if (oldWidget.isDisable != widget.isDisable || oldWidget.isLoading != widget.isLoading) {
      updateStates();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    if (!_controller.isClosed) {
      _controller.close();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.semanticId,
      button: {
        AppWidgetType.button,
        AppWidgetType.checkbox,
        AppWidgetType.radioButton,
        AppWidgetType.toggle,
        AppWidgetType.bubble,
        AppWidgetType.tabs,
      }.contains(widget.type),
      textField: {
        AppWidgetType.input,
        AppWidgetType.inputMultiSelect,
        AppWidgetType.inputMultiSelectItem,
        AppWidgetType.inputMultiSelectToken,
      }.contains(widget.type),
      link: widget.type == AppWidgetType.link,
      enabled: !widget.isDisable,
      child: InkWell(
        focusNode: widget.focusNode,
        hoverColor: Colors.transparent,
        focusColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        onFocusChange: (value) {
          if (widget.onFocus != null) {
            widget.onFocus!(value);
          }
          isFocus = value;
          updateStates();
        },
        onHover: (value) {
          if (widget.onHover != null) {
            widget.onHover!(value);
          }
          isHover = value;
          updateStates();
        },
        onTap: widget.isDisable
            ? null
            : () {
                isTap = true;
                updateStates();
                widget.onTap?.call();

                Future.delayed(const Duration(milliseconds: 100)).then((_) {
                  isTap = false;
                  updateStates();
                });
              },
        child: StreamBuilder(
          stream: _controller.stream,
          builder: (context, snapshot) {
            final states = snapshot.data ?? [];
            return widget.builder(states.isEmpty ? getStates() : states);
          },
        ),
      ),
    );
  }
}

class AppSingleGesture extends StatelessWidget {
  const AppSingleGesture({
    required this.builder,
    this.onTap,
    this.onHover,
    this.focusNode,
    this.onFocus,
    this.isDisable = false,
    this.isLoading = false,
    this.type = AppWidgetType.button,
    this.semanticId,
    super.key,
  });

  final bool isLoading;
  final bool isDisable;
  final VoidCallback? onTap;
  final void Function(bool isHover)? onHover;
  final void Function(bool isFocus)? onFocus;
  final FocusNode? focusNode;
  final AppWidgetType type;
  final String? semanticId;
  final Widget Function(BuildContext context, AppWidgetState state) builder;

  @override
  Widget build(BuildContext context) {
    return AppGesture(
      type: type,
      semanticId: semanticId,
      onTap: onTap,
      onHover: onHover,
      onFocus: onFocus,
      focusNode: focusNode,
      isDisable: isDisable,
      isLoading: isLoading,
      builder: (currStates) {
        AppWidgetState state = AppWidgetState.normal;

        if (currStates.contains(AppWidgetState.loading)) {
          state = AppWidgetState.loading;
        } else if (currStates.contains(AppWidgetState.disable)) {
          state = AppWidgetState.disable;
        } else if (currStates.contains(AppWidgetState.onTap)) {
          state = AppWidgetState.onTap;
        } else if (currStates.contains(AppWidgetState.focus)) {
          state = AppWidgetState.focus;
        } else if (currStates.contains(AppWidgetState.hover)) {
          state = AppWidgetState.hover;
        }

        return builder(context, state);
      },
    );
  }
}
