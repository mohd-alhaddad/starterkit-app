part of '../widgets.dart';

class PasswordFieldWidget extends StatefulWidget {
  const PasswordFieldWidget({
    required this.controller,
    required this.labelText,
    this.validator,
    super.key,
  });

  final TextEditingController controller;
  final String labelText;
  final FormFieldValidator<String>? validator;

  @override
  State<PasswordFieldWidget> createState() => _PasswordFieldWidgetState();
}

class _PasswordFieldWidgetState extends State<PasswordFieldWidget> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    return TextFieldWidget(
      controller: widget.controller,
      labelText: widget.labelText,
      obscureText: _obscured,
      validator: widget.validator,
      prefixIcon: Icon(
        Icons.lock_outline_rounded,
        color: context.colors.grey700,
        size: 20.h,
      ),
      suffixIcon: IconButton(
        splashRadius: 20,
        onPressed: () => setState(() => _obscured = !_obscured),
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: Icon(
            _obscured
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            key: ValueKey<bool>(_obscured),
            color: context.colors.grey700,
            size: 20.h,
          ),
        ),
      ),
    );
  }
}
