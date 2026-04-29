part of '../widgets.dart';

class ConfirmModal extends StatelessWidget {
  const ConfirmModal({this.onConfirmPressed, this.subTitle, this.title, super.key});

  final String? title;
  final String? subTitle;
  final dynamic Function()? onConfirmPressed;

  static Future<bool?> show(
    BuildContext context, {
    dynamic Function()? onConfirmPressed,
    String? title,
    String? subTitle,
  }) async {
    return CustomBottomSheet.show<bool>(
      context: context,
      builder: (context) {
        return ConfirmModal(onConfirmPressed: onConfirmPressed, title: title, subTitle: subTitle);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: context.spaces.spacingXl,

      children: [
        Column(
          spacing: context.spaces.spacingMd,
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

        Row(
          spacing: context.spaces.spacing600,
          children: [
            Expanded(
              child: ButtonPrimaryWidget(
                label: LocaleKeys.confirm.tr(),
                onPressed:
                    onConfirmPressed ??
                    () {
                      context.pop(true);
                    },
              ),
            ),
            Expanded(
              child: ButtonBorderedWidget(
                label: LocaleKeys.back.tr(),
                onPressed: () {
                  context.pop(false);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
