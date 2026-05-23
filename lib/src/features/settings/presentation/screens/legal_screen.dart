import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';
import 'package:starterkit_mobile/src/core/widgets/widgets.dart';
import 'package:starterkit_mobile/src/features/legal/data/di/di.dart';
import 'package:starterkit_mobile/src/features/legal/legal_slugs.dart';
import 'package:starterkit_mobile/src/features/legal/presentation/providers/legal_document_provider.dart';

/// Privacy Policy + Terms screens. The body comes from the backend
/// (`/v1/legal/{slug}`) and is cached in SharedPreferences via
/// `LegalRepository`, so subsequent opens render instantly while a fresh
/// copy is fetched in the background.
///
/// First-launch (cold cache + offline) shows a retry banner. Cached + online
/// shows the stale copy first, then silently swaps to the latest body if
/// the server's `version` is higher.
///
/// AppBar title stays a localized string (Privacy / Terms) so the screen
/// header is fast to render and consistent in either locale; only the body
/// content waits on the network.

@RoutePage()
class PrivacyPolicyScreen extends ConsumerWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => _LegalScaffold(
        slug: LegalSlugs.privacyPolicy,
        title: LocaleKeys.privacy_policy.tr(),
      );
}

@RoutePage()
class TermsOfServiceScreen extends ConsumerWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => _LegalScaffold(
        slug: LegalSlugs.termsOfService,
        title: LocaleKeys.terms_of_service.tr(),
      );
}

class _LegalScaffold extends ConsumerWidget {
  const _LegalScaffold({required this.slug, required this.title});

  final String slug;
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docAsync = ref.watch(legalDocumentProvider(slug));
    return AppScaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: RefreshIndicator(
        onRefresh: () async {
          // Invalidate cache and re-fetch — the family provider's stream
          // already handles invalidation reactively, so we just bump it.
          ref.invalidate(legalDocumentProvider(slug));
          // Wait until the first emission so the pull-to-refresh spinner
          // dismisses at the right time.
          await ref.read(legalDocumentProvider(slug).future);
        },
        child: docAsync.when(
          loading: () => const DetailSkeleton(),
          error: (e, _) => _ErrorWithRetry(
            message: e.toString(),
            onRetry: () => ref.invalidate(legalDocumentProvider(slug)),
          ),
          data: (doc) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
            child: TextWidget(
              doc.body,
              style: context.textStyles.bodyMdRegular14.copyWith(
                color: context.colors.grey800,
                height: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ErrorWithRetry extends StatelessWidget {
  const _ErrorWithRetry({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  /// Cold-cache + offline error. The repository's stream-based `get` only
  /// surfaces an error when both happen at the same time, so this is the
  /// first-launch-without-network state.
  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsetsDirectional.all(context.spaces.spacing600),
      children: [
        SizedBox(height: 40.h),
        EmptyStateWidget(
          icon: Icons.cloud_off_rounded,
          title: LocaleKeys.no_internet_connection.tr(),
          subtitle: message,
          actionLabel: LocaleKeys.retry.tr(),
          actionIcon: Icons.refresh_rounded,
          onAction: onRetry,
        ),
      ],
    );
  }
}
