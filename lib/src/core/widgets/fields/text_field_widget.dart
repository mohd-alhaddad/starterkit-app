part of '../widgets.dart';

class TextFieldWidget extends StatelessWidget with _MixinFormField {
  const TextFieldWidget({
    this.controller,
    this.labelText,
    this.validator,
    this.onChanged,
    this.constraints,
    this.onTap,
    this.contentPadding,
    this.radius,
    this.color,
    this.keyboardType,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.initialValue,
    this.style,
    this.onEditingComplete,
    this.focusNode,
    this.readOnly = false,
    this.autofocus = false,
    this.prefixIcon,
    this.suffixIcon,
    this.prefixIconConstraints,
    this.suffixIconConstraints,
    this.obscureText = false,
    this.maxLines = 1,
    this.minLines = 1,
    this.withBorder,
    this.height,
    this.textAlign = TextAlign.start,
    this.borderRadius,
    this.borderSide,
    this.focusedBorder,
    this.autovalidateMode = AutovalidateMode.disabled,
    this.border,
    this.textDirection,
    this.labelTextStyle,
    super.key,
    this.floatingLabelAlignment,
    this.floatingLabelBehavior,
  });

  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final String? initialValue;
  final VoidCallback? onEditingComplete;
  final bool obscureText;
  final bool autofocus;
  final bool? withBorder;
  final int? maxLines;
  final int? minLines;
  final double? height;
  final FormFieldValidator<String>? validator;
  final String? labelText;
  final Widget? prefixIcon;
  final BoxConstraints? prefixIconConstraints;
  final Widget? suffixIcon;
  final BoxConstraints? suffixIconConstraints;
  final BoxConstraints? constraints;
  final ValueChanged<String>? onChanged;
  final Radius? radius;
  final GestureTapCallback? onTap;
  final bool readOnly;
  final EdgeInsetsGeometry? contentPadding;
  final Color? color;
  final FocusNode? focusNode;
  final TextStyle? style;
  final BorderRadius? borderRadius;
  final BorderSide? borderSide;
  final InputBorder? focusedBorder;
  final AutovalidateMode autovalidateMode;
  final InputBorder? border;
  final TextDirection? textDirection;
  final TextStyle? labelTextStyle;
  final TextAlign textAlign;
  final FloatingLabelAlignment? floatingLabelAlignment;
  final FloatingLabelBehavior? floatingLabelBehavior;

  @override
  Widget build(BuildContext context) {
    return FormFieldWidget<String>(
      key: initialValue != null ? Key(initialValue!) : null,
      labelText: labelText,
      validator: validator,
      labelTextStyle: labelTextStyle,
      autovalidateMode: autovalidateMode,
      initialValue:
          (true == controller?.text.isNotEmpty ? controller?.text : null) ??
          initialValue,
      builder: (field) {
        controller?.addListener(() {
          if (context.mounted) {
            field.didChange(controller?.text);
          }
        });
        return TextFormField(
          textDirection: textDirection,
          textAlign: textAlign,
          obscureText: obscureText,
          autofocus: autofocus,
          focusNode: focusNode,
          initialValue: initialValue,
          controller: controller,

          readOnly: readOnly,
          onChanged: (value) {
            field.didChange(value);

            if (field.hasError && field.validate() == null) {
              field.validate();
            }
            onChanged?.call(value);
          },
          maxLines: maxLines,
          minLines: minLines,
          onEditingComplete: onEditingComplete,
          onTap: onTap,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          textCapitalization: textCapitalization,
          textInputAction: textInputAction,
          style:
              style ??
              context.textStyles.bodyMdRegular14.copyWith(
                color: context.colors.textPrimary,
              ),
          decoration: inputDecoration(
            hasError: field.hasError,
            errorText: field.errorText,

            context,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            floatingLabelBehavior: floatingLabelBehavior,
            floatingLabelAlignment: floatingLabelAlignment,
            prefixIconConstraints:
                prefixIconConstraints ??
                BoxConstraints(minWidth: 60.h, minHeight: 20.h),
            suffixIconConstraints:
                suffixIconConstraints ??
                BoxConstraints(minWidth: 60.h, minHeight: 20.h),
            constraints: constraints,
            border: field.hasError
                ? CustomOutlineInputBorder(
                    borderSide: BorderSide(color: context.colors.red600),
              borderRadius: BorderRadius.all(context.corners.lg),

                  )
                : border,
            labelText: labelText,
            contentPadding: contentPadding,
            color: color,
            labelStyle:
                labelTextStyle ??
                context.textStyles.bodyMdMedium16.copyWith(
                  color: context.colors.textTertiary,
                ),
            borderRadius: borderRadius,
            borderSide: field.hasError
                ? BorderSide(color: context.colors.red600)
                : borderSide,
            focusedBorder: field.hasError
                ? CustomOutlineInputBorder(
                    borderSide: BorderSide(color: context.colors.red600),
                    borderRadius: BorderRadius.all(context.corners.lg),
                  )
                : focusedBorder,
          ),
        );
      },
    );
  }
}
