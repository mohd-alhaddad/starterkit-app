part of '../widgets.dart';

class OperationInfoModal extends StatelessWidget {
  const OperationInfoModal({required this.icon, this.subTitle, this.title, this.onPressed, super.key});

  final String? title;
  final String? subTitle;
  final String icon;
  final dynamic Function()? onPressed;

  static void showSuccess(BuildContext context, {String? title, String? subTitle, dynamic Function()? onPressed}) {
    CustomBottomSheet.show<void>(
      context: context,
      showHeader: false,
      builder: (context) {
        return OperationInfoModal(
          title: title,
          subTitle: subTitle,
          onPressed: onPressed,
          icon: Assets.icons.checkmarkCircle01.path,
        );
      },
    );
  }

  static void showError(BuildContext context, {String? title, String? subTitle, dynamic Function()? onPressed}) {
    CustomBottomSheet.show<void>(
      context: context,
      showHeader: false,
      builder: (context) {
        return OperationInfoModal(
          title: title,
          subTitle: subTitle,
          onPressed: onPressed,
          icon: Assets.icons.cancelCircle.path,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: IconButton(
            padding: EdgeInsets.all(context.spaces.spacing300),
            style: IconButton.styleFrom(
              backgroundColor: Colors.transparent,
              side: BorderSide(color: context.colors.grey100),
              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(context.corners.lg)),
            ),
            onPressed: () => context.pop(),
            icon: ImageSvgAsset(Assets.icons.cancel01.path, width: 24.h, color: context.colors.black).translate,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          spacing: context.spaces.spacing600,
          children: [
            ImageWidget(icon, height: 104.h, width: 104.h),
            Column(
              spacing: context.spaces.spacingXs,
              children: [
                if (title != null)
                  TextWidget(
                    title,
                    style: context.textStyles.displayXLgBold20.copyWith(color: context.colors.textPrimary),
                    textAlign: TextAlign.center,
                  ),
                if (subTitle != null)
                  TextWidget(
                    subTitle,
                    style: context.textStyles.bodyMdMedium14.copyWith(color: context.colors.textSecondary),
                    textAlign: TextAlign.center,
                  ),
              ],
            ),

            ButtonPrimaryWidget(
              onPressed:
                  onPressed ??
                  () {
                    context.popX();
                  },
              label: 'تم',
            ),
          ],
        ),
      ],
    );
  }
}
