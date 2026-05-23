import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starterkit_mobile/src/config/app_router.dart';
import 'package:starterkit_mobile/src/features/legal/data/di/di.dart';
import 'package:starterkit_mobile/src/features/legal/data/models/legal_document.dart';

/// Family-keyed by slug. Yields the cached copy synchronously (so the
/// screen renders instantly on second open), then yields again with the
/// fresh server copy IF the version differs. Errors only surface when
/// there's no cache AND the network fails.
///
/// Usage:
///   final docAsync = ref.watch(legalDocumentProvider(LegalSlugs.privacyPolicy));
///   docAsync.when(
///     loading: () => DetailSkeleton(),
///     error: (e, _) => ErrorWithRetry(...),
///     data: (doc) => Text(doc.body),
///   );
final legalDocumentProvider =
    StreamProvider.autoDispose.family<LegalDocument, String>(
  (ref, slug) {
    final repo = ref.watch(legalRepositoryProvider);
    // Best-effort locale read — the router has a navigatorKey we can use to
    // grab the current BuildContext without a ConsumerWidget detour.
    final ctx = Routers.navigatorKey.currentContext;
    final locale = ctx is BuildContext
        ? ctx.locale.languageCode
        : 'en';
    return repo.get(slug, locale: locale);
  },
);
