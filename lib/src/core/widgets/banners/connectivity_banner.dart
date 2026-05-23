part of '../widgets.dart';

/// Top-of-shell strip that shows a warm warning while the device has no
/// usable internet. Reads [connectivityStatusProvider] — which verifies real
/// reachability, not just hardware state — and animates in/out so it doesn't
/// trip the UI on momentary blips.
///
///   Column(
///     children: [
///       const ConnectivityBanner(),
///       Expanded(child: child),
///     ],
///   )
class ConnectivityBanner extends ConsumerWidget {
  const ConnectivityBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(connectivityStatusProvider);
    final offline = status == ConnectivityStatusEnum.offline;
    return AnimatedSize(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOut,
      alignment: AlignmentDirectional.topCenter,
      child: offline
          ? Material(
              color: context.colors.yellow700,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cloud_off_rounded,
                        size: 18.h,
                        color: Colors.white,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        LocaleKeys.no_internet_connection.tr(),
                        style: context.textStyles.bodySmRegular12.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}
