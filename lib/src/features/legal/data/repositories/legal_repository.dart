import 'dart:async';
import 'dart:convert';

import 'package:starterkit_mobile/src/core/either/either.dart';
import 'package:starterkit_mobile/src/core/local/local_storage.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';
import 'package:starterkit_mobile/src/core/utils/app_logger.dart';
import 'package:starterkit_mobile/src/features/legal/data/models/legal_document.dart';
import 'package:starterkit_mobile/src/features/legal/data/sources/legal_api.dart';

/// Wraps [LegalApi] with a local cache so the user doesn't pay a network
/// round-trip every time they tap Settings → Privacy.
///
/// Behavior is stale-while-revalidate:
///
///   1. [getCached] returns the local copy synchronously (or null).
///   2. [refresh] fires the network request, persists the result on success,
///      and returns the fresh document.
///   3. [get] does both — read cache instantly, kick off a refresh in the
///      background, and yield the latest version when it lands.
///
/// On a network error with a cached copy present, [refresh] returns the
/// existing failure to the caller but leaves the cache intact so the UI
/// keeps showing the old body (it's better than blanking).
class LegalRepository {
  LegalRepository(this._api, this._storage);

  final LegalApi _api;
  final LocalStorage _storage;

  /// Cache key for a (slug, locale) pair. Bumping this prefix invalidates
  /// every cached legal doc — useful if the model shape changes.
  String _cacheKey(String slug, String locale) =>
      'legal:v1:$slug:$locale';

  /// Synchronously read from local cache. Returns null if nothing's cached
  /// or the cached JSON is corrupt (should never happen, but defensive).
  LegalDocument? getCached(String slug, String locale) {
    final raw = _storage.get(_cacheKey(slug, locale));
    if (raw == null || raw.isEmpty) return null;
    try {
      final json = jsonDecode(raw);
      if (json is Map<String, dynamic>) {
        return LegalDocument.fromJson(json);
      }
    } catch (e, st) {
      AppLogger.w('legal', 'Cache parse failed for $slug ($locale): $e\n$st');
    }
    return null;
  }

  /// Hit the network, persist the response, return the fresh document.
  ///
  /// On network failure: returns a [Failure] on the left. The cache is
  /// untouched so the caller can still render the stale copy via
  /// [getCached].
  Future<Either<Failure, LegalDocument>> refresh(
    String slug, {
    required String locale,
  }) async {
    final either = await Either.tryFailure(
      () => _api.show(slug, locale: locale),
    );
    if (either.isLeft) return Left(either.left);

    final response = either.right;
    if (!response.success || response.data == null) {
      return Left(Failure.error(response.message));
    }
    final doc = response.data!;
    await _persist(slug, locale, doc);
    return Right(doc);
  }

  /// Stream that yields the cached doc immediately (if any), then yields
  /// again when a fresh server copy comes back IF the version changed.
  /// If there's no cache and the network fails, throws the failure.
  Stream<LegalDocument> get(String slug, {required String locale}) async* {
    final cached = getCached(slug, locale);
    if (cached != null) yield cached;

    final fresh = await refresh(slug, locale: locale);
    if (fresh.isLeft) {
      if (cached == null) {
        // No cache + offline → tell the caller; the UI shows a retry banner.
        throw fresh.left;
      }
      // Otherwise silently stay on the cached copy.
      return;
    }
    if (cached == null || cached.version != fresh.right.version) {
      yield fresh.right;
    }
  }

  Future<void> _persist(
    String slug,
    String locale,
    LegalDocument doc,
  ) async {
    final encoded = jsonEncode(doc.toJson());
    await _storage.insert(_cacheKey(slug, locale), encoded);
  }

  /// Drop the cached copy for a (slug, locale). Useful for tests, or for
  /// a "force refresh" affordance later.
  Future<void> invalidate(String slug, {required String locale}) {
    return _storage.delete(_cacheKey(slug, locale));
  }
}
