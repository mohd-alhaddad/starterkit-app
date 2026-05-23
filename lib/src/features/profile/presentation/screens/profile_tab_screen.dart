import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/models/form_errors.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/auth/data/models/user.dart';
import 'package:starterkit_mobile/src/features/auth/domain/entities/requests.dart';
import 'package:starterkit_mobile/src/features/profile/presentation/providers/profile_provider.dart';

@RoutePage()
class ProfileTabScreen extends ConsumerWidget {
  const ProfileTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncUser = ref.watch(profileControllerProvider);
    return AppScaffold(
      child: RefreshIndicator(
        onRefresh: () => ref.read(profileControllerProvider.notifier).refresh(),
        child: asyncUser.when(
          loading: () => const DetailSkeleton(),
          error: (e, _) => Center(child: Text(e.toString())),
          data: (user) {
            if (user == null) return const SizedBox.shrink();
            return _Content(user: user, ref: ref);
          },
        ),
      ),
    );
  }
}

class _Content extends StatefulWidget {
  const _Content({required this.user, required this.ref});
  final User user;
  final WidgetRef ref;

  @override
  State<_Content> createState() => _ContentState();
}

class _ContentState extends State<_Content> {
  late final _name = TextEditingController(text: widget.user.name);
  late final _phone = TextEditingController(text: widget.user.phone ?? '');
  final _picker = ImagePicker();
  bool _saving = false;
  bool _uploadingAvatar = false;
  FormErrors _errors = FormErrors.empty;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadAvatar() async {
    if (_uploadingAvatar) return;
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (picked == null || !mounted) return;

    setState(() => _uploadingAvatar = true);
    final failure = await widget.ref
        .read(profileControllerProvider.notifier)
        .uploadAvatar(File(picked.path));
    if (!mounted) return;
    setState(() => _uploadingAvatar = false);

    if (failure == null) {
      showSuccessSnack(context, LocaleKeys.profile_updated.tr());
    } else {
      showErrorSnack(context, failure.errorMsg);
    }
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _errors = FormErrors.empty;
    });
    final failure = await widget.ref
        .read(profileControllerProvider.notifier)
        .updateMe(
          UpdateMeRequest(
            name: _name.text.trim().isEmpty ? null : _name.text.trim(),
            phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
          ),
        );
    if (!mounted) return;
    setState(() => _saving = false);
    if (failure == null) {
      showSuccessSnack(context, LocaleKeys.profile_updated.tr());
    } else {
      setState(() => _errors = FormErrors.fromFailure(failure));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user;
    return ListView(
      padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
      children: [
        Center(
          child: GestureDetector(
            onTap: _pickAndUploadAvatar,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: context.colors.primary500.withAlpha(40),
                  backgroundImage: user.avatarUrl != null
                      ? CachedNetworkImageProvider(user.avatarUrl!)
                      : null,
                  child: user.avatarUrl == null
                      ? Text(
                          user.name.isNotEmpty
                              ? user.name[0].toUpperCase()
                              : '?',
                          style: TextStyle(
                            color: context.colors.primary600,
                            fontSize: 36.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      : null,
                ),
                PositionedDirectional(
                  bottom: -2,
                  end: -2,
                  child: Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      color: context.colors.primary600,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: context.colors.white,
                        width: 2,
                      ),
                    ),
                    child: _uploadingAvatar
                        ? SizedBox(
                            width: 14.r,
                            height: 14.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Icon(
                            Icons.camera_alt_outlined,
                            size: 14.r,
                            color: Colors.white,
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Center(
          child: TextWidget(
            user.name,
            style: context.textStyles.displayXLgBold20.copyWith(
              color: context.colors.grey900,
            ),
          ),
        ),
        if (user.email != null)
          Center(
            child: TextWidget(
              user.email,
              style: context.textStyles.bodyMdRegular14.copyWith(
                color: context.colors.grey700,
              ),
            ),
          ),
        if (user.role != null) ...[
          SizedBox(height: 6.h),
          Center(
            child: Container(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 10.w,
                vertical: 3.h,
              ),
              decoration: BoxDecoration(
                color: context.colors.primary500.withAlpha(30),
                borderRadius: BorderRadius.all(context.corners.full),
              ),
              child: TextWidget(
                user.role!,
                style: context.textStyles.bodySmRegular12.copyWith(
                  color: context.colors.primary700,
                ),
              ),
            ),
          ),
        ],
        SizedBox(height: 12.h),
        Center(child: _EmailVerificationBadge(user: user, ref: widget.ref)),
        SizedBox(height: 24.h),
        TextWidget(
          LocaleKeys.edit_profile.tr(),
          style: context.textStyles.displayLgMedium18.copyWith(
            color: context.colors.grey900,
          ),
        ),
        SizedBox(height: 12.h),
        ApiErrorBanner(errors: _errors),
        TextFieldWidget(
          controller: _name,
          labelText: LocaleKeys.name.tr(),
          prefixIcon: Icon(
            Icons.person_outline_rounded,
            color: context.colors.grey700,
            size: 20.h,
          ),
        ),
        FieldErrorText(name: 'name', errors: _errors),
        SizedBox(height: 12.h),
        TextFieldWidget(
          controller: _phone,
          labelText: LocaleKeys.phone.tr(),
          keyboardType: TextInputType.phone,
          prefixIcon: Icon(
            Icons.phone_outlined,
            color: context.colors.grey700,
            size: 20.h,
          ),
        ),
        FieldErrorText(name: 'phone', errors: _errors),
        SizedBox(height: 20.h),
        ButtonPrimaryWidget(
          onPressed: _saving ? null : _save,
          isLoading: _saving,
          label: LocaleKeys.save.tr(),
        ),
      ],
    );
  }
}

class _EmailVerificationBadge extends StatefulWidget {
  const _EmailVerificationBadge({required this.user, required this.ref});

  final User user;
  final WidgetRef ref;

  @override
  State<_EmailVerificationBadge> createState() =>
      _EmailVerificationBadgeState();
}

class _EmailVerificationBadgeState extends State<_EmailVerificationBadge> {
  bool _resending = false;

  Future<void> _resend() async {
    if (_resending) return;
    setState(() => _resending = true);
    final email = widget.user.email;
    if (email == null) {
      setState(() => _resending = false);
      return;
    }
    final ok = await widget.ref
        .read(profileControllerProvider.notifier)
        .resendVerificationEmail(email);
    if (!mounted) return;
    setState(() => _resending = false);
    if (ok) {
      showInfoSnack(context, LocaleKeys.verification_sent.tr());
    }
  }

  @override
  Widget build(BuildContext context) {
    final verified = widget.user.emailVerified ?? false;

    if (verified) {
      return Container(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 12.w,
          vertical: 6.h,
        ),
        decoration: BoxDecoration(
          color: context.colors.green50,
          borderRadius: BorderRadius.all(context.corners.full),
          border: Border.all(
            color: context.colors.green600.withValues(alpha: 0.4),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.verified_rounded,
              color: context.colors.green600,
              size: 18.h,
            ),
            SizedBox(width: 6.w),
            TextWidget(
              LocaleKeys.email_verified.tr(),
              style: context.textStyles.bodyMdMedium14.copyWith(
                color: context.colors.green600,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.all(14.w),
      decoration: BoxDecoration(
        color: context.colors.yellow50,
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(
          color: context.colors.yellow700.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.mark_email_unread_rounded,
                color: context.colors.yellow700,
                size: 22.h,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: TextWidget(
                  LocaleKeys.email_not_verified.tr(),
                  style: context.textStyles.bodyMdMedium14.copyWith(
                    color: context.colors.yellow800,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 6.h),
          TextWidget(
            LocaleKeys.email_not_verified_hint.tr(),
            style: context.textStyles.bodySmRegular12.copyWith(
              color: context.colors.grey800,
            ),
          ),
          SizedBox(height: 12.h),
          ButtonPrimaryWidget(
            onPressed: _resending ? null : _resend,
            isLoading: _resending,
            label: LocaleKeys.resend_verification.tr(),
            color: context.colors.yellow700,
            prefixIcon: Icon(
              Icons.send_rounded,
              color: context.colors.white,
              size: 18.h,
            ),
          ),
        ],
      ),
    );
  }
}
