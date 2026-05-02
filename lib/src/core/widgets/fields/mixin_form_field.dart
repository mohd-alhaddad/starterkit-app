part of '../widgets.dart';

mixin _MixinFormField {
  InputDecoration inputDecoration(
    BuildContext context, {
    Widget? prefixIcon,
    Widget? suffixIcon,
    BoxConstraints? prefixIconConstraints,
    BoxConstraints? suffixIconConstraints,
    BoxConstraints? constraints,
    InputBorder? border,
    String? labelText,
    EdgeInsetsGeometry? contentPadding,
    Color? color,
    TextStyle? labelStyle,
    BorderRadius? borderRadius,
    BorderSide? borderSide,
    InputBorder? focusedBorder,
    bool? hasError,
    String? errorText,
    FloatingLabelAlignment? floatingLabelAlignment,
    FloatingLabelBehavior? floatingLabelBehavior,
  }) {
    return InputDecoration(
      label: TextWidget(
        labelText,

        style:
            labelStyle ??
            context.textStyles.bodyMdRegular16.copyWith(
              color: context.colors.textTertiary,
            ),
      ),
      errorText: errorText,
      errorMaxLines: 3,
      errorStyle: context.textStyles.bodySmRegular12.copyWith(
        color: context.colors.red600,
      ),
      floatingLabelAlignment: floatingLabelAlignment,
      floatingLabelBehavior: floatingLabelBehavior,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      prefixIconConstraints: prefixIconConstraints,
      suffixIconConstraints: suffixIconConstraints,
      fillColor:
          color ??
          (hasError ?? false
              ? context.colors.red50
              : context.colors.fillColor),

      filled: true,
      isDense: true,
      constraints: constraints,
      contentPadding:
          contentPadding ??
          EdgeInsets.symmetric(
            vertical: context.spaces.spacing400,
            horizontal: context.spaces.spacing400,
          ),
      border: CustomOutlineInputBorder(
        borderRadius: borderRadius ?? BorderRadius.all(context.corners.lg),
        borderSide: borderSide ?? BorderSide(color: context.colors.grey100),
      ),
      enabledBorder: CustomOutlineInputBorder(
        borderRadius: borderRadius ?? BorderRadius.all(context.corners.lg),
        borderSide: borderSide ?? BorderSide(color: context.colors.grey100),
      ),
      focusedBorder:
          focusedBorder ??
          CustomOutlineInputBorder(
            borderRadius: borderRadius ?? BorderRadius.all(context.corners.lg),
            borderSide:
                borderSide ?? BorderSide(color: context.colors.primary500),
          ),
      disabledBorder: CustomOutlineInputBorder(
        borderRadius: borderRadius ?? BorderRadius.all(context.corners.lg),
        borderSide: borderSide ?? BorderSide(color: context.colors.white),
      ),
      focusedErrorBorder: CustomOutlineInputBorder(
        borderRadius: borderRadius ?? BorderRadius.all(context.corners.lg),
        borderSide: borderSide ?? BorderSide(color: context.colors.red50),
      ),
      errorBorder: CustomOutlineInputBorder(
        borderRadius: borderRadius ?? BorderRadius.all(context.corners.lg),
        borderSide: borderSide ?? BorderSide(color: context.colors.red600),
      ),
    );
  }
}

class CustomOutlineInputBorder extends InputBorder {
  /// Creates an underline border for an [InputDecorator].
  ///
  /// The [borderSide] parameter defaults to [BorderSide.none] (it must not be
  /// null). Applications typically do not specify a [borderSide] parameter
  /// because the input decorator substitutes its own, using [copyWith], based
  /// on the current theme and [InputDecorator.isFocused].
  ///
  /// The [borderRadius] parameter defaults to a value where the top left
  /// and right corners have a circular radius of 4.0. The [borderRadius]
  /// parameter must not be null.
  const CustomOutlineInputBorder({
    super.borderSide = const BorderSide(),
    this.borderRadius = const BorderRadius.all(Radius.circular(4)),
    this.gapPadding = 4.0,
  }) : assert(gapPadding >= 0.0);

  /// Horizontal padding on either side of the border's
  /// [InputDecoration.labelText] width gap.
  ///
  /// This value is used by the [paint] method to compute the actual gap width.

  final double gapPadding;

  /// The radii of the border's rounded rectangle corners.
  ///
  /// When this border is used with a filled input decorator, see
  /// [InputDecoration.filled], the border radius defines the shape
  /// of the background fill as well as the bottom left and right
  /// edges of the underline itself.
  ///
  /// By default the top right and top left corners have a circular radius
  /// of 4.0.
  final BorderRadius borderRadius;

  @override
  bool get isOutline => false;

  @override
  CustomOutlineInputBorder copyWith({
    BorderSide? borderSide,
    BorderRadius? borderRadius,
    double? gapPadding,
  }) {
    return CustomOutlineInputBorder(
      borderSide: borderSide ?? this.borderSide,
      borderRadius: borderRadius ?? this.borderRadius,
      gapPadding: gapPadding ?? this.gapPadding,
    );
  }

  @override
  EdgeInsetsGeometry get dimensions {
    return EdgeInsets.only(bottom: borderSide.width);
  }

  @override
  CustomOutlineInputBorder scale(double t) {
    return CustomOutlineInputBorder(
      borderSide: borderSide.scale(t),
      borderRadius: borderRadius * t,
      gapPadding: gapPadding * t,
    );
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()..addRRect(
      borderRadius
          .resolve(textDirection)
          .toRRect(rect)
          .deflate(borderSide.width),
    );
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    return Path()..addRRect(borderRadius.resolve(textDirection).toRRect(rect));
  }

  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) {
    if (a is CustomOutlineInputBorder) {
      return CustomOutlineInputBorder(
        borderSide: BorderSide.lerp(a.borderSide, borderSide, t),
        borderRadius: BorderRadius.lerp(a.borderRadius, borderRadius, t)!,
        gapPadding: a.gapPadding,
      );
    }
    return super.lerpFrom(a, t);
  }

  @override
  ShapeBorder? lerpTo(ShapeBorder? b, double t) {
    if (b is CustomOutlineInputBorder) {
      return CustomOutlineInputBorder(
        borderSide: BorderSide.lerp(borderSide, b.borderSide, t),
        borderRadius: BorderRadius.lerp(borderRadius, b.borderRadius, t)!,
        gapPadding: b.gapPadding,
      );
    }
    return super.lerpTo(b, t);
  }

  /// Draw a horizontal line at the bottom of [rect].
  ///
  /// The [borderSide] defines the line's color and weight. The `textDirection`
  /// `gap` and `textDirection` parameters are ignored.
  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    double? gapStart,
    double gapExtent = 0.0,
    double gapPercentage = 0.0,
    TextDirection? textDirection,
  }) {
    final paint = borderSide.toPaint();
    final outer = borderRadius.toRRect(rect);
    final center = outer.deflate(borderSide.width / 2.0);

    canvas.drawRRect(center, paint);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is InputBorder && other.borderSide == borderSide;
  }

  @override
  int get hashCode => borderSide.hashCode;
}
