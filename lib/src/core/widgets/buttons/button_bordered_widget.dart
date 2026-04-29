part of '../widgets.dart';

class ButtonBorderedWidget extends StatelessWidget {
  const ButtonBorderedWidget({
    required this.onPressed,
    super.key,
    this.prefixIcon,
    this.suffixIcon,
    this.label,
    this.backgroundColor,
    this.textStyle,
    this.borderRadius,
    this.height,
    this.borderColor,
    this.textColor,
  });

  final VoidCallback onPressed;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? label;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final BorderRadiusGeometry? borderRadius;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: backgroundColor ?? context.colors.grey50,
      height: height ?? 42.h,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.all(context.corners.full),
        side: BorderSide(color: borderColor ?? context.colors.grey200),
      ),
      padding: EdgeInsetsGeometry.symmetric(
        vertical: context.spaces.spacing400,
      ),
      elevation: 0,
      highlightElevation: 0,
      focusElevation: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: context.spaces.spacing200,
        children: [
          ?prefixIcon,
          if (label != null)
            Flexible(
              child: TextWidget(
                label,
                style:
                    textStyle ??
                    context.textStyles.bodyMdMedium16.copyWith(
                      color: textColor ?? context.colors.textPrimary,
                    ),
              ),
            ),
          ?suffixIcon,
        ],
      ),
    );
  }
}
