import 'package:json_annotation/json_annotation.dart';

part 'legal_document.g.dart';

/// Mirrors `App\Http\Resources\LegalDocumentResource` on the API side.
///
/// Used for any server-owned static content — privacy policy, terms of
/// service, EULA, cookie policy, etc. Identified by [slug] and stored per
/// [locale]; the backend falls back to `en` if a translation is missing.
///
/// [version] is the cache-bust signal: the FE compares its cached version
/// against the response and refreshes the body when they differ. See
/// `LegalRepository.get` for the stale-while-revalidate flow.
@JsonSerializable()
class LegalDocument {
  const LegalDocument({
    required this.slug,
    required this.locale,
    required this.title,
    required this.body,
    required this.version,
    this.updatedAt,
  });

  factory LegalDocument.fromJson(Map<String, dynamic> json) =>
      _$LegalDocumentFromJson(json);

  final String slug;
  final String locale;
  final String title;
  final String body;
  final int version;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$LegalDocumentToJson(this);
}
