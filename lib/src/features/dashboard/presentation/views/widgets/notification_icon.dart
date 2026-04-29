part of 'dashboard_widgets.dart';


class NotificationIcon extends ConsumerWidget {
  const NotificationIcon({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final unreadCount = 0;
    return Stack(
      children: [
        IconButton(
          onPressed: () {

          },
          icon: ImageSvgAsset(Assets.icons.notification02.path, width: 24.h),
        ),
        if (unreadCount > 0)
          PositionedDirectional(
            start: 8,
            top: 8,
            child: Container(
              height: 16.h,
              width: 16.h,
              decoration: ShapeDecoration(color: context.colors.red500, shape: const CircleBorder()),
              child: Center(
                child: TextWidget(
                  unreadCount.toString(),
                  style: context.textStyles.bodySmRegular12.copyWith(color: context.colors.white, height: 1),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
