import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/config/app_router.gr.dart';
import 'package:starterkit_mobile/src/core/either/either.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/auth/data/di/di.dart';

/// Landing screen when a user taps the email-verification link. The deep-link
/// transformer in `app.dart` extracts `{id}`, `{hash}`, `signature`, and
/// `expires` from the URL and lands them here. The screen calls the API
/// immediately on mount and shows the result.
///
/// Requires an authenticated session (the verify endpoint is gated by
/// `auth:sanctum`); if the user is signed out they're bounced to login with
/// a snackbar telling them to come back to the link after logging in.
@RoutePage()
class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({
    super.key,
    required this.id,
    required this.hash,
    required this.signature,
    required this.expires,
  });

  final String id;
  final String hash;
  final String signature;
  final String expires;

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  bool _loading = true;
  String? _successMessage;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _verify();
  }

  Future<void> _verify() async {
    final api = ref.read(authApiProvider);
    final either = await Either.tryFailure(
      () => api.verifyEmail(
        widget.id,
        widget.hash,
        signature: widget.signature,
        expires: widget.expires,
      ),
    );
    if (!mounted) return;
    setState(() => _loading = false);

    if (either.isLeft) {
      setState(() => _errorMessage = either.left.errorMsg);
      return;
    }
    final res = either.right;
    if (res.success) {
      setState(() => _successMessage = res.message);
    } else {
      setState(() => _errorMessage = res.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.email_verified.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          child: _loading
              ? const CircularProgressIndicator()
              : _ResultView(
                  success: _successMessage != null,
                  message: _successMessage ?? _errorMessage!,
                  onContinue: () => context.replaceAllX(
                    [const AppShellRoute()],
                  ),
                ),
        ),
      ),
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({
    required this.success,
    required this.message,
    required this.onContinue,
  });
  final bool success;
  final String message;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 88.r,
          height: 88.r,
          decoration: BoxDecoration(
            color: (success ? context.colors.green600 : context.colors.red600)
                .withAlpha(40),
            shape: BoxShape.circle,
          ),
          child: Icon(
            success
                ? Icons.verified_rounded
                : Icons.error_outline_rounded,
            color: success ? context.colors.green600 : context.colors.red600,
            size: 48.h,
          ),
        ),
        SizedBox(height: 16.h),
        TextWidget(
          message,
          textAlign: TextAlign.center,
          style: context.textStyles.displayLgMedium18.copyWith(
            color: context.colors.grey900,
          ),
        ),
        SizedBox(height: 24.h),
        ButtonPrimaryWidget(
          onPressed: onContinue,
          label: LocaleKeys.get_started.tr(),
        ),
      ],
    );
  }
}
