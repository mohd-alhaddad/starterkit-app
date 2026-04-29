part of '../widgets.dart';

/*
class CheckboxWidget extends StatelessWidget {
  const CheckboxWidget({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 1.5,
      child: CupertinoCheckbox(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.all(context.corners.xs),
          side: BorderSide(color: context.colors.grey300),
        ),
        value: value,
        onChanged: onChanged,
        activeColor: context.colors.textBrandPrimary,
        checkColor: context.colors.white,
        fillColor: WidgetStateProperty.resolveWith<Color>((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.disabled)) {
            return CupertinoColors.white.withValues(alpha: 0.5);
          }
          if (states.contains(WidgetState.selected)) {
            return context.colors.textBrandPrimary;
          }
          return context.colors.white;
        }),

      ),
    );
  }
}


 */

class CheckboxWidget extends StatelessWidget {
  const CheckboxWidget({
    required this.value,
    required this.onChanged,
    this.size,
    this.iconSize,
    super.key,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final double? size;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      behavior: HitTestBehavior.translucent,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        width: size ?? 20.h,
        height: size ?? 20.h,
        decoration: BoxDecoration(
          color: value ? context.colors.textBrandPrimary : context.colors.white,
          borderRadius: BorderRadius.all(context.corners.xs),
          border: Border.all(
            color: value
                ? context.colors.textBrandPrimary
                : context.colors.grey300,
          ),
        ),
        child: value
            ? Center(
                child: Assets.icons.tick.svg(
                  height: iconSize ?? 16.h,
                  width: iconSize ?? 16.h,
                ),
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
