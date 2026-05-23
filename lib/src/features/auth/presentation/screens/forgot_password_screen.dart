import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/models/form_errors.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/auth/data/di/di.dart';
import 'package:starterkit_mobile/src/features/auth/domain/entities/requests.dart';

@RoutePage()
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _email = TextEditingController();
  bool _submitting = false;
  FormErrors _errors = FormErrors.empty;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _submitting = true;
      _errors = FormErrors.empty;
    });
    final repo = ref.read(authRepositoryProvider);
    final either = await repo.forgotPassword(
      ForgotPasswordRequest(email: _email.text.trim()),
    );
    if (!mounted) return;
    setState(() => _submitting = false);

    if (either.isLeft) {
      setState(() => _errors = FormErrors.fromFailure(either.left));
      return;
    }
    final response = either.right;
    if (!response.success) {
      // Repo returns Right(ApiResponse) even on logical failures (the call
      // itself succeeded with success=false). Surface via the banner.
      setState(() => _errors = FormErrors.fromResponse(response));
      return;
    }
    showInfoSnack(context, LocaleKeys.reset_email_sent.tr());
    // Pop back to login — the snackbar persists across the pop because
    // ScaffoldMessenger lives at the app level.
    context.popX();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.forgot_password.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextWidget(
                LocaleKeys.forgot_password_subtitle.tr(),
                style: context.textStyles.bodyMdRegular14.copyWith(
                  color: context.colors.grey700,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              ApiErrorBanner(errors: _errors),
              TextFieldWidget(
                controller: _email,
                labelText: LocaleKeys.email.tr(),
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icon(
                  Icons.mail_outline_rounded,
                  color: context.colors.grey700,
                  size: 20.h,
                ),
              ),
              FieldErrorText(name: 'email', errors: _errors),
              SizedBox(height: 24.h),
              RateLimitedSubmitButton(
                errors: _errors,
                onPressed: _submit,
                isLoading: _submitting,
                prefixIcon: Icon(
                  Icons.send_rounded,
                  color: context.colors.white,
                  size: 20.h,
                ),
                label: LocaleKeys.submit.tr(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
