part of '../widgets.dart';

class ButtonPrimaryWidget extends StatefulWidget {
  const ButtonPrimaryWidget({
    this.color,
    this.onPressed,
    this.label,
    this.textColor,
    this.textStyle,
    this.disable = false,
    this.isLoading,
    this.child,
    this.borderRadius,
    this.height,
    super.key,
    this.prefixIcon,
    this.suffixIcon,
  });

  final Color? color;
  final Color? textColor;
  final String? label;
  final TextStyle? textStyle;
  final Widget? child;
  final dynamic Function()? onPressed;
  final bool disable;
  final bool? isLoading;
  final double? height;
  final BorderRadiusGeometry? borderRadius;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  @override
  State<ButtonPrimaryWidget> createState() => _ButtonPrimaryWidgetState();
}

class _ButtonPrimaryWidgetState extends State<ButtonPrimaryWidget> {
  late bool isLoading;

  @override
  void initState() {
    isLoading = widget.isLoading ?? false;
    super.initState();
  }

  Future<void> _handlePress() async {
    setState(() {
      isLoading = true;
    });
    await widget.onPressed!();
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ButtonBaseWidget(
      disable: true == widget.disable || isLoading,
      minWidth: double.infinity,
      height: widget.height ?? 48.h,
      shape: RoundedRectangleBorder(
        borderRadius:
            widget.borderRadius ?? BorderRadius.all(context.corners.full),
      ),
      color: widget.color ?? context.colors.primary500,

      onPressed: widget.onPressed != null ? _handlePress : null,
      child: Builder(
        builder: (context) {
          if (isLoading) {
            return CupertinoActivityIndicator(
              color: context.colors.white,
              radius: 12,
            );
          }
          return widget.child ??
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: context.spaces.spacing200,
                children: [
                  ?widget.prefixIcon,
                  if (widget.label != null)
                    Flexible(
                      child: TextWidget(
                        widget.label,
                        style:
                            widget.textStyle ??
                            context.textStyles.bodyMdMedium16.copyWith(
                              color: widget.textColor ?? context.colors.white,
                            ),
                      ),
                    ),
                  ?widget.suffixIcon,
                ],
              );
        },
      ),
    );
  }
}

class ButtonBaseWidget extends StatelessWidget {
  const ButtonBaseWidget({
    required this.shape,
    required this.color,
    required this.onPressed,
    required this.child,
    this.disabledColor,
    this.disable,
    this.padding,
    this.height,
    this.minWidth,
    super.key,
  });

  final ShapeBorder? shape;
  final Color? color;
  final Color? disabledColor;
  final VoidCallback? onPressed;
  final Widget? child;
  final double? minWidth;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final bool? disable;

  @override
  Widget build(BuildContext context) {
    return MaterialButtonWidget(
      elevation: 0,
      shape: shape,
      color: color,
      disabledColor: disabledColor ?? color,
      height: height,
      padding: padding,
      minWidth: minWidth,
      onPressed: true == disable
          ? null
          : () {
              onPressed?.call();
            },
      child: child,
    );
  }
}

class MaterialButtonWidget extends StatelessWidget {
  const MaterialButtonWidget({
    required this.onPressed,
    required this.child,
    this.minWidth,
    this.height,
    this.padding,
    this.color,
    this.disabledColor,
    this.shape,
    this.elevation,
    this.focusElevation = 0,
    this.highlightElevation = 0,
    this.hoverElevation = 0,
    super.key,
  });

  final void Function()? onPressed;
  final Widget? child;
  final double? minWidth;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color? disabledColor;
  final ShapeBorder? shape;
  final double? elevation;
  final double? focusElevation;
  final double? highlightElevation;
  final double? hoverElevation;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: () {
        onPressed?.call();
        HapticFeedback.mediumImpact();
      },
      height: height,
      minWidth: minWidth,
      padding: padding,
      color: color,
      disabledColor: disabledColor,
      shape: shape,
      elevation: elevation,
      hoverElevation: hoverElevation,
      focusElevation: focusElevation,
      highlightElevation: highlightElevation,
      child: child,
    );
  }
}
