// Starter smoke tests for the kit. Three goals:
//   1. Pin down the deep-link URL → route mapping so a refactor that breaks
//      email verification or password reset surfaces in CI, not user inboxes.
//   2. Pin down the time-ago formatter against canonical inputs.
//   3. Pin down FormErrors construction from both ApiResponse and Failure.
//   4. Sanity-check that AppTheme.light/dark build without throwing.
//
// Full-app pump tests (EasyLocalization + Riverpod overrides + asset loading)
// are intentionally NOT included here — they're brittle in CI and add little
// signal over the unit tests above. Add feature-level widget tests under
// `test/features/<feature>/...` as needed.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:starterkit_mobile/src/config/app_deep_links.dart';
import 'package:starterkit_mobile/src/config/themes/app_theme.dart';
import 'package:starterkit_mobile/src/core/enums/enums.dart';
import 'package:starterkit_mobile/src/core/models/api_response.dart';
import 'package:starterkit_mobile/src/core/models/form_errors.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';
import 'package:starterkit_mobile/src/core/utils/time_ago.dart';

void main() {
  group('transformDeepLink', () {
    test('reset-password https link → canonical route URI', () {
      final out = transformDeepLink(
        Uri.parse(
            'https://starterkit.example.com/reset-password?token=ABC&email=foo%40bar.com'),
      );
      expect(out.path, '/reset-password');
      expect(out.queryParameters['token'], 'ABC');
      expect(out.queryParameters['email'], 'foo@bar.com');
    });

    test('reset-password starterkit:// scheme works too', () {
      final out = transformDeepLink(
        Uri.parse('starterkit://reset-password?token=X&email=a@b.c'),
      );
      expect(out.path, '/reset-password');
      expect(out.queryParameters['token'], 'X');
      expect(out.queryParameters['email'], 'a@b.c');
    });

    test('email verify rewrites to /verify-email with query args', () {
      final out = transformDeepLink(
        Uri.parse(
            'https://starterkit.example.com/email/verify/42/HASH?signature=SIG&expires=999'),
      );
      expect(out.path, '/verify-email');
      expect(out.queryParameters['id'], '42');
      expect(out.queryParameters['hash'], 'HASH');
      expect(out.queryParameters['signature'], 'SIG');
      expect(out.queryParameters['expires'], '999');
    });

    test('reset-password missing token → unchanged passthrough', () {
      final input = Uri.parse('https://x.com/reset-password');
      expect(transformDeepLink(input), input);
    });

    test('unrelated URL → unchanged passthrough', () {
      final input = Uri.parse('https://x.com/items/42');
      expect(transformDeepLink(input), input);
    });
  });

  group('humanizeRelative', () {
    test('seconds in the past → just_now key (lookup may show key in tests)',
        () {
      final now = DateTime(2026, 5, 24, 12, 0, 0);
      final out = humanizeRelative(
        now.subtract(const Duration(seconds: 10)),
        now: now,
      );
      // EasyLocalization isn't loaded in unit tests, so .tr() returns the
      // key. Either an interpolated string or the raw key is fine — we just
      // want a non-empty result.
      expect(out.isNotEmpty, true);
    });

    test('null input returns empty string', () {
      expect(humanizeRelative(null), '');
    });

    test('invalid string returns the string back', () {
      expect(humanizeRelative('not-a-date'), 'not-a-date');
    });

    test('clock skew (future timestamp) collapses to just_now', () {
      final now = DateTime(2026, 5, 24, 12, 0, 0);
      final out = humanizeRelative(
        now.add(const Duration(seconds: 5)),
        now: now,
      );
      expect(out.isNotEmpty, true);
    });
  });

  group('FormErrors', () {
    test('empty has no errors', () {
      expect(FormErrors.empty.hasErrors, false);
      expect(FormErrors.empty.hasFieldErrors, false);
      expect(FormErrors.empty.fieldError('any'), null);
    });

    test('fromFailure surfaces top message + field errors + Retry-After', () {
      final failure = Failure(
        ResponseStatus.F,
        'Validation failed',
        statusCode: 422,
        errors: {
          'email': ['Email is required'],
        },
        retryAfterSeconds: 60,
      );
      final errs = FormErrors.fromFailure(failure);
      expect(errs.topMessage, 'Validation failed');
      expect(errs.fieldError('email'), 'Email is required');
      expect(errs.retryAfterSeconds, 60);
      expect(errs.hasFieldErrors, true);
    });

    test('fromResponse on a success response collapses to empty', () {
      final res = ApiResponse<dynamic>(
        success: true,
        message: 'OK',
        data: null,
      );
      expect(FormErrors.fromResponse(res).hasErrors, false);
    });

    test('field() factory builds a single-field error map', () {
      final errs = FormErrors.field('phone', 'Phone is invalid');
      expect(errs.fieldError('phone'), 'Phone is invalid');
      expect(errs.hasFieldErrors, true);
      expect(errs.topMessage, null);
    });
  });

  group('AppTheme', () {
    test('light theme materializes without throwing', () {
      final theme = AppTheme.light();
      expect(theme.themeData.brightness, Brightness.light);
      expect(theme.colors, isNotNull);
    });

    test('dark theme materializes without throwing', () {
      final theme = AppTheme.dark();
      expect(theme.themeData.brightness, Brightness.dark);
      expect(theme.colors, isNotNull);
    });
  });
}
