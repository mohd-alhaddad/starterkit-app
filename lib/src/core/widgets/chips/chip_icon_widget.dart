part of '../widgets.dart';

class ChipIconWidget extends StatelessWidget {
  const ChipIconWidget({
    required this.text,
    required this.icon,

    this.onTap,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    super.key,
  });

  factory ChipIconWidget.error({
    required String text,
    required String icon,
    required BuildContext context,
    void Function()? onTap,
  }) {
    return ChipIconWidget(
      text: text,
      icon: icon,
      onTap: onTap,
      backgroundColor: context.colors.red50,
      borderColor: context.colors.red600,
      textColor: context.colors.red600,
    );
  }

  final String text;
  final String icon;
  final void Function()? onTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.all(context.corners.full),
        
        child: Ink(
          padding: EdgeInsetsGeometry.symmetric(
            vertical: context.spaces.spacing200,
            horizontal: context.spaces.spacing300,
          ),
          decoration: BoxDecoration(
            color: backgroundColor ?? context.colors.grey50,
            borderRadius: BorderRadiusGeometry.all(context.corners.full),
            border: Border.all(color: borderColor ?? context.colors.grey100),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: context.spaces.spacing200,
            children: [
              ImageWidget(
                icon,
                height: 20.h,
                width: 20.h,
                color: textColor ?? context.colors.grey1000,
              ),
              TextWidget(
                text,
                style: context.textStyles.bodySmMedium12.copyWith(
                  color: textColor ?? context.colors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
