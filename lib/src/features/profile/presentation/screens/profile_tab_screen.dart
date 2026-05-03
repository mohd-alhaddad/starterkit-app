import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/providers/language_state.dart';
import 'package:starterkit/src/core/utils/currency_format.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/auth/data/models/user.dart';
import 'package:starterkit/src/features/auth/domain/entities/requests.dart';
import 'package:starterkit/src/features/auth/presentation/providers/session_state.dart';
import 'package:starterkit/src/features/dashboard/presentation/widgets/ranking_badge.dart';
import 'package:starterkit/src/features/profile/presentation/providers/profile_provider.dart';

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
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text(e.toString())),
          data: (user) {
            if (user == null) {
              return const SizedBox.shrink();
            }
            return _Content(user: user, ref: ref);
          },
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.user, required this.ref});
  final User user;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final localeCode = contextLocaleCode();
    return ListView(
      padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
      children: [
        Center(child: RankingBadge(tier: user.rankingTier, size: 100)),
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
        SizedBox(height: 8.h),
        Center(child: _EmailVerificationBadge(user: user, ref: ref)),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          decoration: BoxDecoration(
            color: context.colors.white,
            borderRadius: BorderRadius.all(context.corners.lg),
            border: Border.all(color: context.colors.grey100),
          ),
          child: Column(
            children: [
              _Row(
                label: LocaleKeys.total_verified.tr(),
                value: formatSar(
                  user.totalVerifiedContribution,
                  localeCode: localeCode,
                ),
              ),
              const Divider(),
              _Row(
                label: LocaleKeys.next_tier.tr(),
                value: user.nextTier ?? '—',
              ),
              if (user.amountToNextTier != null) ...[
                const Divider(),
                _Row(
                  label: LocaleKeys.amount_to_next.tr(),
                  value: formatSar(
                    user.amountToNextTier,
                    localeCode: localeCode,
                  ),
                ),
              ],
            ],
          ),
        ),
        SizedBox(height: 16.h),
        TextWidget(
          LocaleKeys.settings.tr(),
          style: context.textStyles.displayLgMedium18.copyWith(
            color: context.colors.grey900,
          ),
        ),
        SizedBox(height: 8.h),
        _LanguageRow(),
        _PrivacyToggle(
          icon: Icons.workspace_premium_outlined,
          label: LocaleKeys.hide_ranking.tr(),
          value: user.hideRanking ?? false,
          onChanged: (v) => ref
              .read(profileControllerProvider.notifier)
              .updateMe(UpdateMeRequest(hideRanking: v)),
        ),
        _PrivacyToggle(
          icon: Icons.visibility_off_outlined,
          label: LocaleKeys.hide_payments_on_open.tr(),
          value: user.hidePaymentsOnOpen ?? false,
          onChanged: (v) => ref
              .read(profileControllerProvider.notifier)
              .updateMe(UpdateMeRequest(hidePaymentsOnOpen: v)),
        ),
        _PrivacyToggle(
          icon: Icons.notifications_active_outlined,
          label: LocaleKeys.notify_in_app.tr(),
          value: user.notifyInApp ?? true,
          onChanged: (v) => ref
              .read(profileControllerProvider.notifier)
              .updateMe(UpdateMeRequest(notifyInApp: v)),
        ),
        _PrivacyToggle(
          icon: Icons.mark_email_read_outlined,
          label: LocaleKeys.notify_external.tr(),
          value: user.notifyExternal ?? true,
          onChanged: (v) => ref
              .read(profileControllerProvider.notifier)
              .updateMe(UpdateMeRequest(notifyExternal: v)),
        ),
        SizedBox(height: 16.h),
        ButtonBorderedWidget(
          onPressed: () => _logout(context),
          label: LocaleKeys.logout.tr(),
          prefixIcon: Icon(
            Icons.logout_rounded,
            color: context.colors.primary500,
            size: 20.h,
          ),
        ),
      ],
    );
  }

  Future<void> _logout(BuildContext context) async {
    final confirmed = await ConfirmModal.show(
      context,
      title: LocaleKeys.logout.tr(),
      subTitle: LocaleKeys.confirm_logout.tr(),
    );
    if (confirmed == true && context.mounted) {
      await ref.read(sessionStateProvider.notifier).logout();
      if (context.mounted) {
        context.replaceAllX([const AuthLoginRoute()]);
      }
    }
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget(
            label,
            style: context.textStyles.bodyMdRegular14.copyWith(
              color: context.colors.grey700,
            ),
          ),
          TextWidget(value, style: context.textStyles.bodyMdMedium14),
        ],
      ),
    );
  }
}

class _LanguageRow extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageStateProvider);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.language),
      title: Text(LocaleKeys.language.tr()),
      trailing: TextButton(
        onPressed: () =>
            ref.read(languageStateProvider.notifier).switchLanguage(),
        child: Text(lang == 'ar' ? 'English' : 'العربية'),
      ),
    );
  }
}

class _PrivacyToggle extends StatelessWidget {
  const _PrivacyToggle({
    required this.label,
    required this.value,
    required this.onChanged,
    this.icon,
  });

  final String label;
  final bool value;
  final void Function(bool) onChanged;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      value: value,
      onChanged: onChanged,
      secondary: icon == null
          ? null
          : Icon(icon, color: context.colors.grey700, size: 22.h),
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
      OperationInfoModal.showSuccess(
        context,
        subTitle: LocaleKeys.verification_sent.tr(),
      );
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
