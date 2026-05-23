part of '../widgets.dart';

/// Top-level form banner. Shows the [FormErrors.topMessage] above a bulleted
/// list of every field error in [FormErrors.fields]. Collapses to an empty
/// box when [errors] has nothing to report — safe to mount unconditionally
/// near the top of a form.
///
///   FormErrors _errors = FormErrors.empty;
///   ...
///   ApiErrorBanner(errors: _errors)
class ApiErrorBanner extends StatelessWidget {
  const ApiErrorBanner({super.key, required this.errors});

  final FormErrors errors;

  @override
  Widget build(BuildContext context) {
    if (!errors.hasErrors) return const SizedBox.shrink();
    final msg = errors.topMessage;
    return Container(
      width: double.infinity,
      margin: EdgeInsetsDirectional.symmetric(vertical: 8.h),
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: context.colors.red50,
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(color: context.colors.red600.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (msg != null)
            Row(
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  color: context.colors.red600,
                  size: 20.h,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: TextWidget(
                    msg,
                    style: context.textStyles.bodyMdMedium14.copyWith(
                      color: context.colors.red600,
                    ),
                  ),
                ),
              ],
            ),
          if (errors.fields.isNotEmpty) ...[
            SizedBox(height: msg == null ? 0 : 6.h),
            for (final entry in errors.fields.entries)
              Padding(
                padding: EdgeInsetsDirectional.only(
                  top: 2.h,
                  start: msg == null ? 0 : 28.w,
                ),
                child: TextWidget(
                  '• ${entry.value.join(', ')}',
                  style: context.textStyles.bodySmRegular12.copyWith(
                    color: context.colors.red700,
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
