import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/config/app_router.gr.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/models/form_errors.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/auth/data/di/di.dart';
import 'package:starterkit_mobile/src/features/auth/domain/entities/requests.dart';

/// Landing screen for the password-reset deep link. Activated when the user
/// taps a `https://yourdomain/reset-password?token=…&email=…` (universal
/// link) or a `starterkit://reset-password?token=…&email=…` (custom-scheme
/// fallback) URL from their inbox. The deep-link transformer in `app.dart`
/// extracts the query params and lands them here.
@RoutePage()
class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({
    super.key,
    required this.token,
    required this.email,
  });

  /// One-shot reset token, signed by the backend. Required by the API.
  final String token;

  /// Pre-filled email (read-only on the form). Required by the API to
  /// uniquely identify which user is resetting.
  final String email;

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _submitting = false;
  FormErrors _errors = FormErrors.empty;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_password.text != _confirm.text) {
      setState(() => _errors = FormErrors.field(
            'password_confirmation',
            LocaleKeys.passwords_do_not_match.tr(),
          ));
      return;
    }
    setState(() {
      _submitting = true;
      _errors = FormErrors.empty;
    });

    final either =
        await ref.read(authRepositoryProvider).resetPassword(
              ResetPasswordRequest(
                email: widget.email,
                token: widget.token,
                password: _password.text,
                passwordConfirmation: _confirm.text,
              ),
            );
    if (!mounted) return;
    setState(() => _submitting = false);

    if (either.isLeft) {
      setState(() => _errors = FormErrors.fromFailure(either.left));
      return;
    }
    final res = either.right;
    if (!res.success) {
      setState(() => _errors = FormErrors.fromResponse(res));
      return;
    }
    showSuccessSnack(context, res.message);
    context.replaceAllX([const AuthLoginRoute()]);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.reset_password.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ApiErrorBanner(errors: _errors),
              // Read-only email — shown so the user knows which account
              // they're resetting. Not editable; the backend ties the token
              // to this address.
              Container(
                padding: EdgeInsetsDirectional.all(context.spaces.spacing300),
                decoration: BoxDecoration(
                  color: context.colors.grey50,
                  borderRadius: BorderRadius.all(context.corners.lg),
                  border: Border.all(color: context.colors.grey100),
                ),
                child: Row(
                  children: [
                    Icon(Icons.mail_outline_rounded,
                        color: context.colors.grey700, size: 20.h),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: TextWidget(
                        widget.email,
                        style: context.textStyles.bodyMdRegular14.copyWith(
                          color: context.colors.grey800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              PasswordFieldWidget(
                controller: _password,
                labelText: LocaleKeys.new_password.tr(),
              ),
              FieldErrorText(name: 'password', errors: _errors),
              SizedBox(height: 12.h),
              PasswordFieldWidget(
                controller: _confirm,
                labelText: LocaleKeys.confirm_new_password.tr(),
              ),
              FieldErrorText(name: 'password_confirmation', errors: _errors),
              SizedBox(height: 24.h),
              RateLimitedSubmitButton(
                errors: _errors,
                onPressed: _submit,
                isLoading: _submitting,
                label: LocaleKeys.submit.tr(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
