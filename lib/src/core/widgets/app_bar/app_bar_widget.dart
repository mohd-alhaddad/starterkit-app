part of '../widgets.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    required this.title,
    this.backgroundColor,
    this.actions,
    this.leading,
    this.centerTitle = true,
    this.canPop = true,
    this.leadingWidth,
    this.titleTextStyle,
    super.key,
  });

  final Widget? leading;
  final String? title;
  final List<Widget>? actions;
  final bool centerTitle;
  final bool canPop;
  final Color? backgroundColor;
  final double? leadingWidth;
  final TextStyle? titleTextStyle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(top: Platform.isIOS ? 0: context.spaces.spacing400),
      child: AppBar(
        elevation: 0,
        toolbarHeight: 46.h,
        backgroundColor: backgroundColor,
        surfaceTintColor: backgroundColor ?? context.colors.white,
        centerTitle: centerTitle,

        title: TextWidget(
          title,
          style: titleTextStyle ?? context.textStyles.displayXLgBold20.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
        leadingWidth: leadingWidth ?? (50.h + context.spaces.spacing400),
        leading:
            leading ??
            (context.canPop && canPop
                ? Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: context.spaces.spacing400,
                    ),
                    child: IconButton(
                      padding: EdgeInsets.all(context.spaces.spacing300),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        side: BorderSide(color: context.colors.grey100),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.all(
                            context.corners.lg,
                          ),
                        ),
                      ),
                      onPressed: () => context.pop(),
                      icon: ImageSvgAsset(
                        Assets.icons.arrowNarrowRight.path,
                        width: 24.h,
                        color: context.colors.black,
                      ).translate,
                    ),
                  )
                : null),
        automaticallyImplyLeading: false,
        actions: [
          ...actions ?? [],
          // SizedBox(width: context.insets.paddingXlg),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(Platform.isIOS ? 50.h: 70.h);
}
