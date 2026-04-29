part of '../widgets.dart';

class CustomExpansionTile extends StatefulWidget {
  const CustomExpansionTile({
    required this.child,
    required this.title,
    this.icon,
    this.enableIconExpandedChange = true,
    this.enableChildPadding = true,
    this.initiallyExpanded = true,
    this.borderRadius,
    this.border,
    this.backgroundColor,
    this.childPadding,
    super.key,
  });

  final Widget? icon;
  final Widget? child;
  final String title;
  final bool enableIconExpandedChange;
  final bool enableChildPadding;
  final bool initiallyExpanded;
  final double? borderRadius;
  final BorderSide? border;
  final Color? backgroundColor;
  final EdgeInsets? childPadding;

  @override
  State<CustomExpansionTile> createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> {
  ValueNotifier<bool> expanded = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    expanded = ValueNotifier(widget.initiallyExpanded);
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      onExpansionChanged: (value) {
        if (widget.child != null) {
          expanded.value = value;
        }
      },
      initiallyExpanded: widget.initiallyExpanded,
      title: SizedBox(
        child: Row(
          mainAxisSize: MainAxisSize.min,

          children: [
            if (widget.icon != null) ...[
              widget.icon!,
              context.spaces.spacing300.horizontalSpace,
            ],
            Expanded(
              child: TextWidget(
                widget.title,
                style: context.textStyles.bodyMdMedium14.copyWith(
                  color: context.colors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
      tilePadding: EdgeInsets.symmetric(horizontal: 16.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(context.corners.lgInc),
        side: widget.border ?? BorderSide(color: context.colors.grey100),
      ),
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(context.corners.lgInc),
        side: widget.border ?? BorderSide(color: context.colors.grey100),
      ),
      backgroundColor: widget.backgroundColor ?? context.colors.white,
      collapsedBackgroundColor: widget.backgroundColor ?? context.colors.white,
      trailing: ValueListenableBuilder<bool>(
        valueListenable: expanded,
        builder: (context, value, child) {
          return Container(
            margin: value == true && widget.enableIconExpandedChange
                ? EdgeInsetsDirectional.only(bottom: 15.w)
                : null,
            child: Icon(
              value == false && widget.enableIconExpandedChange
                  ? Icons.add_rounded
                  : Icons.minimize_rounded,
              color: value == false && widget.enableIconExpandedChange
                  ? context.colors.textBrandPrimary
                  : context.colors.grey100,
            ),
          );
        },
      ),
      children: [
        if (widget.child != null)
          Container(
            alignment: AlignmentDirectional.centerStart,
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: context.colors.grey100)),
            ),
            margin:
                widget.childPadding ??
                EdgeInsetsDirectional.all(
                  context.spaces.spacing400,
                ).copyWith(top: 0),
            padding: EdgeInsetsGeometry.only(top: context.spaces.spacing400),
            child: widget.child,
          ),
      ],
    );
  }
}
