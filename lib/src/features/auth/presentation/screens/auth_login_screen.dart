import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/gen/assets.gen.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/auth/domain/entities/requests.dart';
import 'package:starterkit/src/features/auth/presentation/providers/login_controller.dart';

@RoutePage()
class AuthLoginScreen extends ConsumerStatefulWidget {
  const AuthLoginScreen({super.key});

  @override
  ConsumerState<AuthLoginScreen> createState() => _AuthLoginScreenState();
}

class _AuthLoginScreenState extends ConsumerState<AuthLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifier = TextEditingController();
  final _password = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    final either = await ref
        .read(loginControllerProvider.notifier)
        .login(
          LoginRequest(
            identifier: _identifier.text.trim(),
            password: _password.text,
          ),
        );
    if (!mounted) return;
    setState(() => _submitting = false);
    if (either.isRight) {
      context.replaceAllX([const AppShellRoute()]);
    } else {
      OperationInfoModal.showError(context, subTitle: either.left.errorMsg);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      backgroundWidget: const ContainerGradientBg(),
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: EdgeInsetsDirectional.all(16.w),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(height: 16.h),
                      Assets.images.greenLogo.image(
                        width: 112.h,
                        height: 152.h,
                        fit: BoxFit.contain,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextWidget(
                            LocaleKeys.login.tr(),
                            style: context.textStyles.displayXLgBold20.copyWith(
                              color: context.colors.grey900,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          TextWidget(
                            LocaleKeys.login_subtitle.tr(),
                            style: context.textStyles.bodyMdRegular14.copyWith(
                              color: context.colors.grey700,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          TextFieldWidget(
                            controller: _identifier,
                            labelText: LocaleKeys.email_or_phone.tr(),
                            keyboardType: TextInputType.emailAddress,
                            prefixIcon: Icon(
                              Icons.alternate_email_rounded,
                              color: context.colors.grey700,
                              size: 20.h,
                            ),
                            validator: (v) => (v ?? '').trim().isEmpty
                                ? LocaleKeys.field_required.tr()
                                : null,
                          ),
                          SizedBox(height: 12.h),
                          PasswordFieldWidget(
                            controller: _password,
                            labelText: LocaleKeys.password.tr(),
                            validator: (v) => (v ?? '').isEmpty
                                ? LocaleKeys.field_required.tr()
                                : null,
                          ),
                          SizedBox(height: 8.h),
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: TextButton(
                              onPressed: () => context.pushRoute(
                                const ForgotPasswordRoute(),
                              ),
                              child: Text(LocaleKeys.forgot_password.tr()),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          ButtonPrimaryWidget(
                            onPressed: _submit,
                            isLoading: _submitting,
                            prefixIcon: Icon(
                              Icons.login_rounded,
                              color: context.colors.white,
                              size: 20.h,
                            ),
                            label: LocaleKeys.login.tr(),
                          ),
                          SizedBox(height: 12.h),
                          ButtonBorderedWidget(
                            onPressed: () =>
                                context.pushRoute(const AuthRegisterRoute()),
                            label: LocaleKeys.register.tr(),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
