part of '../widgets.dart';

class CardLinkOpen extends StatelessWidget {
  const CardLinkOpen({required this.value, this.title, super.key});

  final String? title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: context.spaces.spacing300,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          TextWidget(
            title,
            style: context.textStyles.bodyMdRegular16.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
        InkWell(
          onTap: () {
           Utils.openUrl(value);
          },
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(context.corners.xl),
              color: context.colors.grey1000,
            ),
            padding: EdgeInsetsGeometry.symmetric(
              horizontal: context.spaces.spacing400,
              vertical: context.spaces.spacing600,
            ),
            child: Row(
              spacing: context.spaces.spacing400,
              children: [
                Assets.icons.link05.svg(),
                TextWidget(
                  value,
                  style: context.textStyles.bodyMdRegular16.copyWith(
                    color: context.colors.white,
                  ),
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.start,
                ),
                const Spacer(),
                Assets.icons.squareArrowLeft02.svg(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
