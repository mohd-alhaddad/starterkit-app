part of '../widgets.dart';

class FormFieldWidget<T> extends StatelessWidget {
  const FormFieldWidget({
    required this.builder,
    required this.labelText,
    this.labelTextStyle,
    this.validator,
    this.initialValue,

    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    super.key,
  });

  final String? labelText;
  final FormFieldBuilder<T> builder;
  final FormFieldValidator<T>? validator;
  final T? initialValue;
  final AutovalidateMode? autovalidateMode;
  final TextStyle? labelTextStyle;

  @override
  Widget build(BuildContext context) {
    return FormField<T>(
      validator: validator,
      initialValue: initialValue,
      autovalidateMode: autovalidateMode ?? AutovalidateMode.onUserInteraction,
      builder: builder,
    );
  }

  // Widget _buildLabel(BuildContext context) {
  //   return Padding(
  //     padding: EdgeInsets.only(bottom: context.insets.paddingXl),
  //     child: Align(
  //       alignment: !context.isEnglish
  //           ? Alignment.centerRight
  //           : Alignment.centerLeft,
  //       child: TextWidget(
  //         labelText,
  //         style:
  //             labelTextStyle ??
  //             context.textStyles.displayXLgMedium24.copyWith(
  //               color: context.colors.green900,
  //             ),
  //         textAlign: context.textAlign,
  //       ),
  //     ),
  //   );
  // }

  // // BoxDecoration boxDecoration({
  // //   required BuildContext context,
  // //   required Color color,
  // //   BorderRadius? borderRadius,
  // // }) =>
  // //     BoxDecoration(
  // //       borderRadius:
  // //       borderRadiusField(context: context, borderRadius: borderRadius),
  // //       border: Border.all(color: color),
  // //     );
  //
  // BorderRadius borderRadiusField({
  //   required BuildContext context,
  //   BorderRadius? borderRadius,
  // }) =>
  //     borderRadius ?? BorderRadius.all(context.corners.rm);
}
