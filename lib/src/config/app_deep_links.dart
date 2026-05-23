/// Deep-link URL rewriter for auto_route.
///
/// Translates incoming universal-link and custom-scheme URLs into the
/// internal path that auto_route knows how to resolve. The transformer is
/// wired into MaterialApp.router's `deepLinkTransformer` in `app.dart`.
///
/// Supported inputs (https + starterkit:// equivalents both work):
///
///   /reset-password?token=ABC&email=foo@bar.com
///       → /reset-password?token=ABC&email=foo%40bar.com
///         (auto_route → ResetPasswordRoute(token, email))
///
///   /email/verify/{id}/{hash}?signature=X&expires=Y
///       → /verify-email?id={id}&hash={hash}&signature=X&expires=Y
///         (auto_route → VerifyEmailRoute(id, hash, signature, expires))
///
/// Anything that doesn't match falls through unchanged so existing in-app
/// `pushRoute(...)` calls keep working.
Uri transformDeepLink(Uri uri) {
  // Reset password: the URL is forwarded as-is — auto_route resolves the
  // ResetPasswordRoute path with the query parameters intact.
  if (uri.path == '/reset-password' &&
      uri.queryParameters.containsKey('token') &&
      uri.queryParameters.containsKey('email')) {
    return Uri(
      path: '/reset-password',
      queryParameters: {
        'token': uri.queryParameters['token']!,
        'email': uri.queryParameters['email']!,
      },
    );
  }

  // Email verify: backend URL is `/email/verify/{id}/{hash}` with a signature
  // query string. Rewrite to the canonical FE path expected by VerifyEmailRoute.
  final segments = uri.pathSegments;
  if (segments.length >= 3 &&
      segments[0] == 'email' &&
      segments[1] == 'verify') {
    final id = segments[2];
    final hash = segments.length > 3 ? segments[3] : '';
    return Uri(
      path: '/verify-email',
      queryParameters: {
        'id': id,
        'hash': hash,
        if (uri.queryParameters['signature'] != null)
          'signature': uri.queryParameters['signature']!,
        if (uri.queryParameters['expires'] != null)
          'expires': uri.queryParameters['expires']!,
      },
    );
  }

  return uri;
}
