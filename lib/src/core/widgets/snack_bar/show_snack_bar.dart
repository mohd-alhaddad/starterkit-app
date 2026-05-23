part of '../widgets.dart';

/// Non-blocking confirmation toast. Use for routine success/info that the
/// user doesn't need to dismiss — saved a form, copied to clipboard, etc.
/// For destructive confirmations or errors that need attention, keep using
/// `OperationInfoModal.showError` / `ConfirmModal.show`.
///
///   showSuccessSnack(context, LocaleKeys.profile_updated.tr());
///   showInfoSnack(context, LocaleKeys.verification_sent.tr());
///   showErrorSnack(context, message); // for inline-not-applicable failures
void showSuccessSnack(BuildContext context, String message) =>
    _showSnack(context, message, _SnackKind.success);

void showInfoSnack(BuildContext context, String message) =>
    _showSnack(context, message, _SnackKind.info);

void showErrorSnack(BuildContext context, String message) =>
    _showSnack(context, message, _SnackKind.error);

enum _SnackKind { success, info, error }

void _showSnack(BuildContext context, String message, _SnackKind kind) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  // Clear any in-flight snackbar so consecutive saves don't queue up four
  // identical toasts.
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(_iconFor(kind), color: Colors.white, size: 20.h),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      backgroundColor: _colorFor(context, kind),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(context.corners.lg),
      ),
      margin: EdgeInsetsDirectional.all(12.w),
      duration: const Duration(seconds: 3),
    ),
  );
}

IconData _iconFor(_SnackKind kind) {
  switch (kind) {
    case _SnackKind.success:
      return Icons.check_circle_outline_rounded;
    case _SnackKind.info:
      return Icons.info_outline_rounded;
    case _SnackKind.error:
      return Icons.error_outline_rounded;
  }
}

Color _colorFor(BuildContext context, _SnackKind kind) {
  switch (kind) {
    case _SnackKind.success:
      return context.colors.green600;
    case _SnackKind.info:
      return context.colors.primary600;
    case _SnackKind.error:
      return context.colors.red600;
  }
}
