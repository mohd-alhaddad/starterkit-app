import 'package:starterkit_mobile/src/core/models/api_response.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';

/// Value type held in form-screen state to drive [ApiErrorBanner] and
/// [FieldErrorText]. Backed by either an [ApiResponse] (forms that surface the
/// raw envelope) or a [Failure] (forms that go through `Either<Failure, T>`
/// repositories — `Failure.errors` is auto-populated from 4xx response bodies
/// by `Either._handleDioException`, so the same shape works for both paths).
///
/// Usage in a form screen:
///
///   FormErrors _errors = FormErrors.empty;
///   ...
///   Future<void> _submit() async {
///     setState(() => _errors = FormErrors.empty);
///     final either = await repo.login(...);
///     if (either.isLeft) {
///       setState(() => _errors = FormErrors.fromFailure(either.left));
///       return;
///     }
///     // success path
///   }
///   ...
///   ApiErrorBanner(errors: _errors)               // top-level
///   TextFieldWidget(controller: _email, ...)      // input
///   FieldErrorText(name: 'email', errors: _errors) // per-field hint
class FormErrors {
  const FormErrors._({
    this.topMessage,
    this.fields = const {},
    this.retryAfterSeconds,
  });

  /// Header message shown by [ApiErrorBanner]. Typically the backend's
  /// `message` field ("Validation failed", "Invalid credentials", etc.) or
  /// a network-error string.
  final String? topMessage;

  /// Field name → list of human-readable messages, matching the 422
  /// `errors` map shape from `App\Utils\ApiResponse::validationError`.
  final Map<String, List<String>> fields;

  /// Seconds until the user can retry — forwarded from `Failure.retryAfterSeconds`
  /// on 429 responses. The `RateLimitedSubmitButton` widget consumes this to
  /// disable itself and render a countdown.
  final int? retryAfterSeconds;

  static const FormErrors empty = FormErrors._();

  /// Build from a raw ApiResponse — non-success means we surface its message
  /// and any `errors` map. Success or null collapses to [empty].
  factory FormErrors.fromResponse(ApiResponse? response) {
    if (response == null || response.success) return empty;
    return FormErrors._(
      topMessage: response.message,
      fields: response.errors ?? const {},
    );
  }

  /// Build from a Failure produced by `Either.tryFailure` — both the top-level
  /// message and the parsed `errors` map are already on the failure.
  factory FormErrors.fromFailure(Failure? failure) {
    if (failure == null) return empty;
    return FormErrors._(
      topMessage: failure.errorMsg,
      fields: failure.errors ?? const {},
      retryAfterSeconds: failure.retryAfterSeconds,
    );
  }

  /// Build directly from a client-side validation map — same shape as the
  /// backend's 422 envelope, useful for in-form checks (password mismatch,
  /// confirmation typed wrong, etc.) so the UI rendering path stays uniform.
  factory FormErrors.fields(
    Map<String, List<String>> fields, {
    String? topMessage,
  }) =>
      FormErrors._(topMessage: topMessage, fields: fields);

  /// Convenience for single-field client checks.
  factory FormErrors.field(String name, String message) => FormErrors._(
        fields: {
          name: [message],
        },
      );

  /// First validation message for [name], or null if the field is clean.
  /// Used by [FieldErrorText] under each input.
  String? fieldError(String name) {
    final list = fields[name];
    if (list == null || list.isEmpty) return null;
    return list.first;
  }

  /// All validation messages for [name], in API order.
  List<String> allFieldErrors(String name) => fields[name] ?? const [];

  /// True when either a top message or any field errors exist — the banner
  /// keys off this to decide whether to render.
  bool get hasErrors => topMessage != null || fields.isNotEmpty;

  /// True when at least one field-keyed error is present.
  bool get hasFieldErrors => fields.isNotEmpty;
}
