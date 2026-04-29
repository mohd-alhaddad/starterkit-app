part of '../widgets.dart';

class SelectableRadioTile<T> extends StatefulWidget {
  const SelectableRadioTile({
    required this.title,
    required this.value,
    required this.isSelected,
    required this.onSelect,
    this.padding,
    this.prefixIcon,
    this.subTitle,
    this.selectedColor,
    this.titleTextDirection,
    super.key,
  });

  final String title;
  final T value;
  final bool isSelected;
  final void Function(T) onSelect;
  final EdgeInsetsGeometry? padding;
  final Widget? prefixIcon;
  final String? subTitle;
  final Color? selectedColor;
  final TextDirection? titleTextDirection;

  @override
  State<SelectableRadioTile<T>> createState() => _SelectableRadioTileState<T>();
}

class _SelectableRadioTileState<T> extends State<SelectableRadioTile<T>> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.all(context.corners.lg),
        onTap: () => widget.onSelect(widget.value),
        child: Ink(
          padding: widget.padding ?? EdgeInsets.all(context.spaces.spacing400),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(context.corners.lg),
            color: widget.isSelected
                ? (widget.selectedColor ?? context.colors.brandColorPrimary50)
                : context.colors.fillColor,
            border: Border.all(
              color: widget.isSelected
                  ? context.colors.primary500
                  : context.colors.grey100,
            ),
          ),
          height: 56.h,
          child: Row(
            spacing: context.spaces.spacing400,
            children: [
              if (widget.prefixIcon != null) ...[widget.prefixIcon!],
              Expanded(
                child: TextWidget(
                  widget.title,
                  style: context.textStyles.bodyMdMedium14.copyWith(
                    color: widget.isSelected
                        ? context.colors.textBrandPrimary
                        : context.colors.textPrimary,
                  ),
                  textDirection: widget.titleTextDirection,
                ),
              ),
              buildRadioWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildRadioWidget() {
    return AnimatedContainer(
      duration: const Duration(microseconds: 300),
      height: 20.h,
      width: 20.h,
      decoration: BoxDecoration(
        color: widget.isSelected
            ? context.colors.green50
            : context.colors.fillColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: widget.isSelected
              ? context.colors.green500
              : context.colors.grey200,
        ),
      ),
      alignment: Alignment.center,

      child: widget.isSelected
          ? Container(
              height: 8.h,
              width: 8.h,
              decoration: BoxDecoration(
                color: context.colors.green500,
                shape: BoxShape.circle,
              ),
            )
          : null,
    );
  }
}
