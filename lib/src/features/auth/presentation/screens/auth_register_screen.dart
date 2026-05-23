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
import 'package:starterkit_mobile/src/features/auth/domain/entities/requests.dart';
import 'package:starterkit_mobile/src/features/auth/presentation/providers/login_controller.dart';

@RoutePage()
class AuthRegisterScreen extends ConsumerStatefulWidget {
  const AuthRegisterScreen({super.key});

  @override
  ConsumerState<AuthRegisterScreen> createState() => _AuthRegisterScreenState();
}

class _AuthRegisterScreenState extends ConsumerState<AuthRegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _passwordConfirm = TextEditingController();
  bool _submitting = false;
  FormErrors _errors = FormErrors.empty;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _passwordConfirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _errors = FormErrors.empty;
    });
    final either = await ref
        .read(loginControllerProvider.notifier)
        .register(
          RegisterRequest(
            name: _name.text.trim(),
            email: _email.text.trim(),
            phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
            password: _password.text,
            passwordConfirmation: _passwordConfirm.text,
          ),
        );
    if (!mounted) return;
    setState(() => _submitting = false);
    if (either.isRight) {
      context.replaceAllX([const AppShellRoute()]);
    } else {
      setState(() => _errors = FormErrors.fromFailure(either.left));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.register.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
            children: [
              ApiErrorBanner(errors: _errors),
              TextFieldWidget(
                controller: _name,
                labelText: LocaleKeys.full_name.tr(),
                prefixIcon: Icon(
                  Icons.person_outline_rounded,
                  color: context.colors.grey700,
                  size: 20.h,
                ),
                validator: (v) => (v ?? '').trim().isEmpty
                    ? LocaleKeys.field_required.tr()
                    : null,
              ),
              FieldErrorText(name: 'name', errors: _errors),
              SizedBox(height: 12.h),
              TextFieldWidget(
                controller: _email,
                labelText: LocaleKeys.email.tr(),
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icon(
                  Icons.mail_outline_rounded,
                  color: context.colors.grey700,
                  size: 20.h,
                ),
                validator: (v) => (v ?? '').trim().isEmpty
                    ? LocaleKeys.field_required.tr()
                    : null,
              ),
              FieldErrorText(name: 'email', errors: _errors),
              SizedBox(height: 12.h),
              TextFieldWidget(
                controller: _phone,
                labelText: LocaleKeys.phone_number.tr(),
                keyboardType: TextInputType.phone,
                prefixIcon: Icon(
                  Icons.phone_outlined,
                  color: context.colors.grey700,
                  size: 20.h,
                ),
              ),
              FieldErrorText(name: 'phone', errors: _errors),
              SizedBox(height: 12.h),
              PasswordFieldWidget(
                controller: _password,
                labelText: LocaleKeys.password.tr(),
                validator: (v) => (v ?? '').length < 8
                    ? LocaleKeys.password_too_short.tr()
                    : null,
              ),
              FieldErrorText(name: 'password', errors: _errors),
              SizedBox(height: 12.h),
              PasswordFieldWidget(
                controller: _passwordConfirm,
                labelText: LocaleKeys.password_confirmation.tr(),
                validator: (v) => (v ?? '') != _password.text
                    ? LocaleKeys.passwords_dont_match.tr()
                    : null,
              ),
              FieldErrorText(name: 'password_confirmation', errors: _errors),
              SizedBox(height: 24.h),
              RateLimitedSubmitButton(
                errors: _errors,
                onPressed: _submit,
                isLoading: _submitting,
                prefixIcon: Icon(
                  Icons.person_add_alt_1_rounded,
                  color: context.colors.white,
                  size: 20.h,
                ),
                label: LocaleKeys.register.tr(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
