import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timer/di/common_provider.dart';
import 'package:timer/ui/styles/icons.dart';
import 'package:timer/ui/widgets/gesture.dart';

class InputModal extends ConsumerStatefulWidget {
  final String hint;
  final String? Function(String value) validate;
  final void Function(String value) onSave;
  const InputModal({required this.hint, required this.onSave, required this.validate, super.key});

  @override
  ConsumerState<InputModal> createState() => _InputState();
}

class _InputState extends ConsumerState<InputModal> {
  final TextEditingController controller = TextEditingController();
  final FocusNode focus = FocusNode();

  bool isEmpty = true;
  String? error;

  void controllerListener() {
    if (error != null) {
      error = null;
      setState(() {});
    }
    final val = controller.text.trim().isEmpty;
    if (val == isEmpty) return;
    isEmpty = val;
    setState(() {});
  }

  void save() {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    error = widget.validate(text);
    if (error != null) {
      setState(() {});
      focus.requestFocus();
      return;
    }

    widget.onSave(controller.text.trim());
    controller.clear();
    setState(() {});
  }

  @override
  void initState() {
    controller.addListener(controllerListener);
    controllerListener();
    super.initState();
  }

  @override
  void dispose() {
    controller.removeListener(controllerListener);
    controller.dispose();
    focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(CommonProvider.themeProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SafeArea(
        child: TextField(
          autofocus: true,
          controller: controller,
          focusNode: focus,
          onEditingComplete: save,
          decoration: InputDecoration(
            errorText: error,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
            fillColor: theme.colorCard,
            filled: true,
            hintText: widget.hint,
            contentPadding: EdgeInsets.fromLTRB(15, 10, 10, 10),
            suffix: AnimatedScale(
              curve: Curves.elasticOut,
              scale: isEmpty ? 0 : 1,
              duration: Duration(milliseconds: 500),
              child: AppSingleGesture(
                onTap: save,
                builder: (context, state) {
                  return DecoratedBox(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: theme.colorAccent),
                    child: SizedBox(width: 60, height: 30, child: AppIcon(AppIcons.add, color: theme.colorCard)),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
