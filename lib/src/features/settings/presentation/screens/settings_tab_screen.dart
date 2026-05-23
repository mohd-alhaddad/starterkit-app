import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/flavors.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/config/app_router.gr.dart';
import 'package:starterkit_mobile/src/core/enums/enums.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/providers/language_state.dart';
import 'package:starterkit_mobile/src/core/providers/theme_notifier.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/auth/data/di/di.dart';
import 'package:starterkit_mobile/src/features/auth/presentation/providers/session_state.dart';

/// Bundles language, theme, account actions (change password, logout), and an
/// about block. New starter projects can extend this with notification prefs,
/// biometric toggle, etc. — pattern after the existing tiles.
@RoutePage()
class SettingsTabScreen extends ConsumerWidget {
  const SettingsTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppScaffold(
      child: ListView(
        padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
        children: [
          _SectionTitle(LocaleKeys.preferences.tr()),
          SizedBox(height: 8.h),
          _Card(child: Column(children: const [_LanguageTile(), Divider(height: 1), _ThemeTile()])),
          SizedBox(height: 24.h),
          _SectionTitle(LocaleKeys.account.tr()),
          SizedBox(height: 8.h),
          _Card(
            child: Column(
              children: const [
                _ChangePasswordTile(),
                Divider(height: 1),
                _LogoutTile(),
                Divider(height: 1),
                _DeleteAccountTile(),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          _SectionTitle(LocaleKeys.legal.tr()),
          SizedBox(height: 8.h),
          _Card(
            child: Column(
              children: const [
                _PrivacyPolicyTile(),
                Divider(height: 1),
                _TermsOfServiceTile(),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          _SectionTitle(LocaleKeys.about.tr()),
          SizedBox(height: 8.h),
          const _Card(child: _AboutTile()),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(color: context.colors.grey100),
      ),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);
  final String title;
  @override
  Widget build(BuildContext context) {
    return TextWidget(
      title,
      style: context.textStyles.displayLgMedium18.copyWith(
        color: context.colors.grey900,
      ),
    );
  }
}

class _LanguageTile extends ConsumerWidget {
  const _LanguageTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageStateProvider);
    return ListTile(
      leading: const Icon(Icons.language_outlined),
      title: Text(LocaleKeys.language.tr()),
      trailing: TextButton(
        onPressed: () =>
            ref.read(languageStateProvider.notifier).switchLanguage(),
        child: Text(lang == 'ar' ? 'English' : 'العربية'),
      ),
    );
  }
}

class _ThemeTile extends ConsumerWidget {
  const _ThemeTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncMode = ref.watch(themeProvider);
    final isDark =
        asyncMode.maybeWhen(data: (m) => m == AppThemeMode.dark, orElse: () => false);
    return SwitchListTile.adaptive(
      secondary: Icon(isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined),
      title: Text(LocaleKeys.dark_mode.tr()),
      value: isDark,
      onChanged: (v) => ref.read(themeProvider.notifier).mode =
          v ? AppThemeMode.dark : AppThemeMode.light,
    );
  }
}

class _ChangePasswordTile extends StatelessWidget {
  const _ChangePasswordTile();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.lock_outline_rounded),
      title: Text(LocaleKeys.change_password.tr()),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => context.pushRoute(const ChangePasswordRoute()),
    );
  }
}

class _LogoutTile extends ConsumerWidget {
  const _LogoutTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      leading: Icon(Icons.logout_rounded, color: context.colors.red600),
      title: Text(
        LocaleKeys.logout.tr(),
        style: TextStyle(color: context.colors.red600),
      ),
      onTap: () async {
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
      },
    );
  }
}

class _DeleteAccountTile extends ConsumerWidget {
  const _DeleteAccountTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      leading: Icon(Icons.delete_forever_outlined,
          color: context.colors.red600),
      title: Text(
        LocaleKeys.delete_account.tr(),
        style: TextStyle(color: context.colors.red600),
      ),
      onTap: () => _confirmAndDelete(context, ref),
    );
  }

  Future<void> _confirmAndDelete(BuildContext context, WidgetRef ref) async {
    // Two-step confirmation: first the standard confirm modal, then a typed
    // "DELETE" gate. App Store reviewers look for both — a single tap-to-delete
    // gets flagged as accidental-action prone.
    final confirmed = await ConfirmModal.show(
      context,
      title: LocaleKeys.delete_account.tr(),
      subTitle: LocaleKeys.delete_account_confirm.tr(),
    );
    if (confirmed != true || !context.mounted) return;

    final typed = await showDialog<String>(
      context: context,
      builder: (ctx) => _TypeToConfirmDialog(),
    );
    if (typed != 'DELETE' || !context.mounted) return;

    final either =
        await ref.read(authRepositoryProvider).deleteAccount();
    if (!context.mounted) return;
    if (either.isRight) {
      // Clear in-memory session so guards bounce back to login.
      ref.read(sessionStateProvider.notifier).session = null;
      OperationInfoModal.showSuccess(
        context,
        subTitle: LocaleKeys.delete_account_done.tr(),
        onPressed: () => context.replaceAllX([const AuthLoginRoute()]),
      );
    } else {
      OperationInfoModal.showError(context, subTitle: either.left.errorMsg);
    }
  }
}

class _TypeToConfirmDialog extends StatefulWidget {
  @override
  State<_TypeToConfirmDialog> createState() => _TypeToConfirmDialogState();
}

class _TypeToConfirmDialogState extends State<_TypeToConfirmDialog> {
  final _controller = TextEditingController();
  bool _matches = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(LocaleKeys.delete_account.tr()),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(LocaleKeys.delete_account_confirm.tr()),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'DELETE',
              border: OutlineInputBorder(),
            ),
            onChanged: (v) => setState(() => _matches = v == 'DELETE'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(null),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        TextButton(
          onPressed:
              _matches ? () => Navigator.of(context).pop('DELETE') : null,
          style: TextButton.styleFrom(foregroundColor: context.colors.red600),
          child: Text(LocaleKeys.delete.tr()),
        ),
      ],
    );
  }
}

class _PrivacyPolicyTile extends StatelessWidget {
  const _PrivacyPolicyTile();
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.policy_outlined),
      title: Text(LocaleKeys.privacy_policy.tr()),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => context.pushRoute(const PrivacyPolicyRoute()),
    );
  }
}

class _TermsOfServiceTile extends StatelessWidget {
  const _TermsOfServiceTile();
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.gavel_outlined),
      title: Text(LocaleKeys.terms_of_service.tr()),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => context.pushRoute(const TermsOfServiceRoute()),
    );
  }
}

class _AboutTile extends StatelessWidget {
  const _AboutTile();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.info_outline_rounded),
      title: Text(LocaleKeys.app_version.tr()),
      subtitle: Text('${F.title} · ${F.name}'),
    );
  }
}
