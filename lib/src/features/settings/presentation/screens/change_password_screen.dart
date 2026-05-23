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
class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();
  bool _submitting = false;
  FormErrors _errors = FormErrors.empty;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _submitting = true;
      _errors = FormErrors.empty;
    });

    // Client-side mismatch check is faster than a round-trip — show it under
    // the `password_confirmation` field directly so it sits in the same spot
    // a 422 from the backend would land.
    if (_next.text != _confirm.text) {
      setState(() {
        _submitting = false;
        _errors = FormErrors.field(
          'password_confirmation',
          LocaleKeys.passwords_do_not_match.tr(),
        );
      });
      return;
    }

    final repo = ref.read(authRepositoryProvider);
    final either = await repo.changePassword(
      ChangePasswordRequest(
        currentPassword: _current.text,
        password: _next.text,
        passwordConfirmation: _confirm.text,
      ),
    );
    if (!mounted) return;
    setState(() => _submitting = false);

    if (either.isLeft) {
      setState(() => _errors = FormErrors.fromFailure(either.left));
      return;
    }
    final response = either.right;
    if (!response.success) {
      setState(() => _errors = FormErrors.fromResponse(response));
      return;
    }
    showSuccessSnack(context, response.message);
    context.popX();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.change_password.tr()),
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
              PasswordFieldWidget(
                controller: _current,
                labelText: LocaleKeys.current_password.tr(),
              ),
              FieldErrorText(name: 'current_password', errors: _errors),
              SizedBox(height: 12.h),
              PasswordFieldWidget(
                controller: _next,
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
              ButtonPrimaryWidget(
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
