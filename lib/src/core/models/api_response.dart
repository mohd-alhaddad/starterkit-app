import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

/// Envelope returned by every endpoint in starterkit-api:
///
///   { success, message, data?, meta?, errors? }
///
/// - `data`: the payload (object / list / null). Typed via the generic `T`.
/// - `meta`: pagination block on paginated endpoints (current_page, last_page,
///   per_page, total, from, to, path, links[]). Always present when the backend
///   trait flattens a paginator — see `App\Traits\ApiResponse::success()`.
/// - `errors`: field-keyed validation map on 422 responses (see
///   `App\Utils\ApiResponse::validationError()`).
@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  const ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.meta,
    this.errors,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);

  final bool success;
  final String message;
  final T? data;
  final PaginationMeta? meta;

  /// Validation failures keyed by field name, e.g.
  ///   { "email": ["The email has already been taken."] }
  final Map<String, List<String>>? errors;

  bool get isSuccess => success;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      _$ApiResponseToJson(this, toJsonT);
}

/// Mirrors Laravel's paginator dump that the ApiResponse trait re-shapes:
/// `meta: { current_page, last_page, per_page, total, from, to, path, links }`.
@JsonSerializable()
class PaginationMeta {
  const PaginationMeta({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
    this.from,
    this.to,
    this.path,
    this.links,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) =>
      _$PaginationMetaFromJson(json);

  @JsonKey(name: 'current_page')
  final int? currentPage;
  @JsonKey(name: 'last_page')
  final int? lastPage;
  @JsonKey(name: 'per_page')
  final int? perPage;
  final int? total;
  final int? from;
  final int? to;
  final String? path;
  final List<PaginationLink>? links;

  bool get hasMore =>
      currentPage != null && lastPage != null && currentPage! < lastPage!;

  Map<String, dynamic> toJson() => _$PaginationMetaToJson(this);
}

@JsonSerializable()
class PaginationLink {
  const PaginationLink({this.url, this.label, this.active});

  factory PaginationLink.fromJson(Map<String, dynamic> json) =>
      _$PaginationLinkFromJson(json);

  final String? url;
  final String? label;
  final bool? active;

  Map<String, dynamic> toJson() => _$PaginationLinkToJson(this);
}
