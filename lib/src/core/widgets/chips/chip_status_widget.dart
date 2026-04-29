part of '../widgets.dart';

class ChipStatusWidget extends StatelessWidget {
  const ChipStatusWidget({
    required this.text,
    super.key,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
  });

  factory ChipStatusWidget.confirmed({
    required String text,

    required BuildContext context,
  }) {
    return ChipStatusWidget(
      text: text,

      backgroundColor: context.colors.blue50,
      borderColor: context.colors.blue200,
      textColor: context.colors.blue900,
    );
  }

  factory ChipStatusWidget.rejected({
    required String text,

    required BuildContext context,
  }) {
    return ChipStatusWidget(
      text: text,

      backgroundColor: context.colors.red50,
      borderColor: context.colors.red300,
      textColor: context.colors.red900,
    );
  }

  final String text;

  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.symmetric(
        vertical: context.spaces.spacing50,
        horizontal: context.spaces.spacing200,
      ),
      decoration: BoxDecoration(
        color: backgroundColor ?? context.colors.grey50,
        borderRadius: BorderRadiusGeometry.all(context.corners.full),
        border: Border.all(color: borderColor ?? context.colors.grey200),
      ),
      child: TextWidget(
        text,
        style: context.textStyles.bodySmMedium12.copyWith(
          color: textColor ?? context.colors.textPrimary,
        ),
      ),
    );
  }
}
