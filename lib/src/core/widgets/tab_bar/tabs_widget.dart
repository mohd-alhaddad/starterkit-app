part of '../widgets.dart';

class TabsWidget extends StatelessWidget {
  const TabsWidget({
    required this.onTap,
    required this.selectedTab,
    required this.tabs,
    this.scrollable = false,
    this.borderRadius,
    this.itemBorderRadius,
    this.backgroundColor,
    this.border,
    this.itemPadding,
    this.padding,
    super.key,
  });

  final ValueChanged<int>? onTap;
  final int? selectedTab;
  final List<TabEntry> tabs;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final BoxBorder? border;
  final EdgeInsets? itemPadding;
  final EdgeInsets? padding;
  final BorderRadius? itemBorderRadius;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    return scrollable
        ? SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: context.spaces.spacingXs,
                children: [
                  for (final tab in tabs)
                    _buildTabWidget(
                      context: context,
                      title: tab.title,
                      icon: tab.icon,
                      index: tabs.indexOf(tab),
                    ),
                ],
              ),
            ),
          )
        : Row(
            children: [
              for (final tab in tabs)
                Flexible(
                  child: _buildTabWidget(
                    context: context,
                    title: tab.title,
                    icon: tab.icon,
                    index: tabs.indexOf(tab),
                  ),
                ),
            ],
          );
  }

  Widget _buildTabWidget({
    required BuildContext context,
    required String? icon,
    required String title,
    required int index,
  }) {
    return InkWell(
      borderRadius: itemBorderRadius ?? BorderRadius.all(context.corners.full),
      onTap: () {
        onTap?.call(index);
      },
      child: Ink(
        padding:
            itemPadding ??
            EdgeInsets.symmetric(
              vertical: context.spaces.spacingMd,
              horizontal: context.spaces.spacingLg,
            ),

        decoration: BoxDecoration(
          color: selectedTab == index
              ? context.colors.textPrimary
              : backgroundColor ?? context.colors.white,
          borderRadius:
              itemBorderRadius ?? BorderRadius.all(context.corners.full),
          border: Border.all(
            color: selectedTab == index
                ? context.colors.textPrimary
                : context.colors.borderBaseTertiary,
          ),
        ),
        child: TextWidget(
          title,
          style: context.textStyles.bodyMdMedium14.copyWith(
            color: selectedTab == index
                ? context.colors.white
                : context.colors.textBaseSecondary,
          ),
          maxLines: 1,
          overflow: TextOverflow.visible,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

@immutable
class TabEntry {
  const TabEntry(this.title, [this.icon]);

  final String title;
  final String? icon;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is TabEntry && other.title == title && other.icon == icon;
  }

  @override
  int get hashCode => Object.hash(title, icon);
}
