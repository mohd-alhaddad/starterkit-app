part of '../widgets.dart';

class FieldCheckboxWidget extends StatelessWidget {
  const FieldCheckboxWidget({
    required this.value,
    required this.onChanged,
    required this.label,
    this.labelStyle,
    super.key,
  });

  final String label;
  final bool value;
  final ValueChanged<bool?> onChanged;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: context.spaces.spacing200,
      children: [
        CheckboxWidget(value: value, onChanged: onChanged),
        TextWidget(
          label,
          style:
              labelStyle ??
              context.textStyles.bodyMdRegular16.copyWith(
                color: context.colors.textPrimary,
              ),
        ),
      ],
    );
  }
}
