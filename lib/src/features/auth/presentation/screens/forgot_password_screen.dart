import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/auth/data/di/di.dart';
import 'package:starterkit/src/features/auth/domain/entities/requests.dart';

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

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _submitting = true);
    final repo = ref.read(authRepositoryProvider);
    final either = await repo.forgotPassword(
      ForgotPasswordRequest(email: _email.text.trim()),
    );
    if (!mounted) return;
    setState(() => _submitting = false);
    if (either.isRight && either.right.success) {
      OperationInfoModal.showSuccess(
        context,
        subTitle: LocaleKeys.reset_email_sent.tr(),
        onPressed: () => context
          ..popX()
          ..popX(),
      );
    } else {
      final msg = either.isRight
          ? either.right.message
          : either.left.errorMsg;
      OperationInfoModal.showError(context, subTitle: msg);
    }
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
            children: [
              TextWidget(
                LocaleKeys.forgot_password_subtitle.tr(),
                style: context.textStyles.bodyMdRegular14.copyWith(
                  color: context.colors.grey700,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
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
              SizedBox(height: 24.h),
              ButtonPrimaryWidget(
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
