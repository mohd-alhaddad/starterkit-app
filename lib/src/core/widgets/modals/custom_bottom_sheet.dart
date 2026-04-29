part of '../widgets.dart';

/// This widget is used to wrap a widget with a default style of bottom sheet.
class CustomBottomSheet extends StatelessWidget {
  const CustomBottomSheet({
    required this.child,
    this.title,
    this.titleWidget,
    this.expandChild = true,
    this.showHeader = true,
    this.maxHeight,
    this.backgroundColor,
    super.key,
  });

  final Widget child;

  /// If true, the child will not be expanded.
  /// The default value is false.
  final bool expandChild;

  final bool showHeader;

  /// title
  final String? title;

  /// title
  final Widget? titleWidget;

  /// The max height of the bottom sheet.
  final double? maxHeight;

  /// The top padding of the bottom sheet.

  /// The background color of the bottom sheet.
  /// The default value is [AppColors.whiteColor].
  final Color? backgroundColor;

  /// The default of height of the bottom sheet.
  double get maxSheetHeight => 0.85.sh;

  /// The default of height of the bottom sheet when keyboard is open.
  double get maxSheetHeightWithKeyboard => 0.92.sh;

  /// Get the max height of the bottom sheet.
  double getMaxHeight(BuildContext context) {
    if (maxHeight != null) return maxHeight!;
    final keyboardIsOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    return keyboardIsOpen ? maxSheetHeightWithKeyboard : maxSheetHeight;
  }

  @override
  Widget build(BuildContext context) {
    final keyboardIsOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            constraints: BoxConstraints(
              maxHeight: getMaxHeight(context),
              minWidth: double.infinity,
            ),
            decoration: BoxDecoration(
              color: backgroundColor ?? context.colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.h),
                topRight: Radius.circular(12.h),
              ),
            ),
            padding: EdgeInsets.only(
              bottom: keyboardIsOpen
                  ? MediaQuery.of(context).viewInsets.bottom
                  : 0.h,
            ),
            child: ClipRRect(
              clipBehavior: Clip.hardEdge,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.h),
                topRight: Radius.circular(12.h),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: context.spaces.paddingXl,
                  vertical: context.spaces.spacing600,
                ),
                child: Column(
                  spacing: context.spaces.paddingXl,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (showHeader)
                      Container(
                        width: 33.h,
                        height: 4.h,
                        decoration: BoxDecoration(
                          color: context.colors.grey400,
                          borderRadius: BorderRadius.all(
                            context.corners.full,
                          ),
                        ),
                      ),
                    if (titleWidget != null)
                      titleWidget!
                    else if (title != null)
                      TextWidget(
                        title,
                        style: context.textStyles.bodyXSmBold10.copyWith(
                          color: context.colors.black,
                        ),
                      ),
                    if (expandChild) Expanded(child: child) else child,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Show the bottom sheet.
  ///
  /// [context] is the context of the widget.
  ///
  /// [builder] is the builder of the bottom sheet.
  ///
  /// [isScrollControlled] is if true, the bottom sheet will be scrollable.
  ///
  /// [backgroundColor] is the background color of the bottom sheet.
  ///
  /// [bodyBackgroundColor] is the background color of the body of the bottom sheet.
  ///
  /// [routeSettings] is the route settings of the bottom sheet.
  ///
  /// [dontExpandeChild] is if true, the child will not be expanded.
  ///
  /// [maxHeight] is the max height of the bottom sheet.
  ///
  /// [topPadding] is the top padding of the bottom sheet.
  ///
  /// [isDismissible] is if true, the bottom sheet will be dismissible.
  ///
  /// [canPop] is if true, the bottom sheet can be popped.
  ///
  /// Note: don't forget to add [ModalScrollController.of(context)] to the controller of the scrollable widget,
  /// if you want to pop the bottom sheet by scrolling.
  ///
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    String? title,
    Widget? titleWidget,
    bool isScrollControlled = true,
    bool showHeader = true,
    Color? backgroundColor,
    Color? bodyBackgroundColor,
    RouteSettings? routeSettings,
    bool expandChild = false,
    double? maxHeight,
    BoxConstraints? boxConstraints,

    bool isDismissible = true,
    bool canPop = true,
    bool useRootNavigator = false,
  }) {
    /// This is just to prevent the bottom sheet from being rebuilt
    /// after closing it by tapping back button on Android devices.
    Widget? child;

    /*
    /// if context doesn't have navigator, use the navigator from NavigationService
    if (Navigator.maybeOf(context) == null) {
      context = NavigationService.instance.navigationContext;
    }
    
     */

    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      backgroundColor: backgroundColor ?? context.colors.primary50,
      routeSettings: routeSettings,
      isDismissible: isDismissible,
      constraints: boxConstraints,
      useRootNavigator: useRootNavigator,
      builder: (context) {
        return child ??= PopScope(
          canPop: canPop,
          child: CustomBottomSheet(
            backgroundColor: bodyBackgroundColor,
            title: title,
            showHeader: showHeader,
            titleWidget: titleWidget,
            expandChild: expandChild,
            maxHeight: maxHeight,
            child: builder(context),
          ),
        );
      },
    );
  }
}
