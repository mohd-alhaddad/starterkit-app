part of 'dashboard_widgets.dart';

class DashboardHeader extends ConsumerWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languageState = ref.watch(languageStateProvider);
    final languageStateNotifier = ref.watch(languageStateProvider.notifier);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spaces.spacing400),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Assets.images.starterkitlogo1.image(width: 68.h, height: 54.h),

          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: languageStateNotifier.switchLanguage,
                child: TextWidget(
                  languageState == 'ar' ? 'en' : 'ع',
                  style: context.textStyles.displayXLgMedium20.copyWith(
                    color: context.colors.black,
                  ),
                ),
              ),
              const NotificationIcon(),
            ],
          ),
        ],
      ),
    );
  }
}
