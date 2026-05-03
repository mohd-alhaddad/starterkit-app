part of '../widgets.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
    this.actionIcon,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData? actionIcon;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsetsDirectional.fromSTEB(
        context.spaces.spacing600,
        context.spaces.spacing800,
        context.spaces.spacing600,
        context.spaces.spacing600,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 96.r,
            height: 96.r,
            decoration: BoxDecoration(
              color: context.colors.primary500.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: context.colors.primary600,
              size: 44.h,
            ),
          ),
          SizedBox(height: 16.h),
          TextWidget(
            title,
            style: context.textStyles.displayLgMedium18.copyWith(
              color: context.colors.grey900,
            ),
            textAlign: TextAlign.center,
          ),
          if (subtitle != null) ...[
            SizedBox(height: 6.h),
            TextWidget(
              subtitle,
              style: context.textStyles.bodyMdRegular14.copyWith(
                color: context.colors.grey700,
              ),
              textAlign: TextAlign.center,
            ),
          ],
          if (actionLabel != null && onAction != null) ...[
            SizedBox(height: 20.h),
            SizedBox(
              width: 220.w,
              child: ButtonPrimaryWidget(
                onPressed: onAction!,
                label: actionLabel,
                prefixIcon: actionIcon == null
                    ? null
                    : Icon(
                        actionIcon,
                        color: Colors.white,
                        size: 20.h,
                      ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
