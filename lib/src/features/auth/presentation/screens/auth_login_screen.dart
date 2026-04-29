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
import 'package:starterkit/src/features/auth/presentation/providers/session_state.dart';

@RoutePage()
class AuthLoginScreen extends ConsumerStatefulWidget {
  const AuthLoginScreen({super.key});

  @override
  ConsumerState<AuthLoginScreen> createState() => _AuthLoginScreenState();
}

class _AuthLoginScreenState extends ConsumerState<AuthLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _employeeCodeController = TextEditingController();
  final _activateCodeController = TextEditingController();

  @override
  void dispose() {
    _employeeCodeController.dispose();
    _activateCodeController.dispose();
    super.dispose();
  }

  Future<void> _submitPhone() async {
    if (_formKey.currentState!.validate()) {
      final request = LoginRequest(
        // employeecode: '0001',
        // activateCode: '62ZPiboTOJ',
        employeecode: _employeeCodeController.text,
        activateCode: _activateCodeController.text.toUpperCase(),
      );
      final either = await ref.read(loginControllerProvider.notifier).login(request);
      ref.read(sessionStateProvider);
      if (either.isRight) {
        if (either.right.isSuccess) {
          context.pushAndRemoveAll(const HomeRoute());
        } else {
          OperationInfoModal.showError(context, subTitle: either.right.errorMsg ?? either.left.errorMsg);
        }
      } else {
        final statusCode = either.left.statusCode;
        OperationInfoModal.showError(
          context,
          subTitle: 401 == statusCode ? LocaleKeys.invalid_employee_or_activation_code.tr() : either.left.errorMsg,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(loginControllerProvider);
    ref.watch(sessionStateProvider);
    return AppScaffold(
      backgroundWidget: const ContainerGradientBg(),

      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Assets.images.starterkitlogo1.image(width: 112.h, height: 89.h),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: context.spaces.spacing600,
                children: [
                  Column(
                    spacing: context.spaces.spacing400,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidget(
                        LocaleKeys.login.tr(),
                        style: context.textStyles.displayLgMedium18.copyWith(color: context.colors.grey900),
                      ),
                      TextWidget(
                        LocaleKeys.login_required_data.tr(),
                        style: context.textStyles.displayXLgBold20.copyWith(color: context.colors.grey900),
                      ),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: context.spaces.spacing400,
                    children: [
                      TextFieldWidget(
                        controller: _employeeCodeController,
                        textDirection: TextDirection.ltr,
                        textAlign: TextAlign.end,
                        labelText: LocaleKeys.employee_number.tr(),
                        prefixIcon: Assets.icons.user02.svg(),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '';
                          }
                          return null;
                        },
                      ),

                      TextFieldWidget(
                        controller: _activateCodeController,
                        textDirection: TextDirection.ltr,
                        textAlign: TextAlign.end,
                        labelText: LocaleKeys.activation_code.tr(),
                        prefixIcon: Assets.icons.key01.svg(),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),

                  ButtonPrimaryWidget(
                    onPressed: () async {
                      await _submitPhone();
                    },
                    label: LocaleKeys.login.tr(),
                  ),
                ],
              ),

              CardLinkOpen(title: LocaleKeys.platform_link.tr(), value: 'http://starterkithr.com/'),
            ],
          ),
        ),
      ),
    );
  }
}
