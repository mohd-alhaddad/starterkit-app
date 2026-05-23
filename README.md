# starterkit-mobile

Flutter mobile companion for the StarterKit v2 stack — pairs with
[`starterkit-api/`](../starterkit-api) (Laravel 13 + Sanctum) for auth, profile,
dashboard, notifications, items CRUD, and settings.

The kit is intentionally narrow: it ships the screens every new app needs and
nothing else. Customize from here.

## 1. Run it

```bash
flutter pub get                                              # install packages
dart run build_runner build --delete-conflicting-outputs     # regen code
dart run flutter_native_splash:create                        # one-time, after editing the splash block
flutter run --flavor development -t lib/main_development.dart
```

If you change `.env`, JSON models, or routes → re-run `build_runner build`.
If you change the splash config in `pubspec.yaml` → re-run `flutter_native_splash:create`.
If something feels off → `flutter clean` then repeat.

The API base URL lives in `.env` (`BASE_URL=...`). The default points to
`http://10.0.2.2:8000/api/v1/` — the Android emulator alias for `localhost`,
where `starterkit-api` runs out of the box.

For iOS simulator change it to `http://127.0.0.1:8000/api/v1/`. For a real
device, use your host machine's LAN IP.

## 2. Folder layout

```
lib/
├── main.dart, app.dart           ← entry point + theme wiring
├── flavors.dart                  ← dev / staging / production flavor titles
├── env/                          ← envied-generated .env binding (BASE_URL)
│
└── src/
    ├── config/
    │   ├── app_router.dart       ← every screen, registered here
    │   └── themes/               ← light + dark color tokens, fonts, spacing
    │
    ├── core/
    │   ├── models/
    │   │   ├── api_response.dart ← envelope { success, message, data?, meta?, errors? }
    │   │   └── form_errors.dart  ← FormErrors value type (from Failure / ApiResponse)
    │   ├── network/
    │   │   └── dio/
    │   │       ├── dio_add_token_interceptor.dart   ← Bearer + 401 → refresh
    │   │       └── dio_logging_interceptor.dart     ← sanitized request/response log
    │   ├── utils/app_logger.dart                    ← AppLogger.d/i/w/e
    │   ├── widgets/                                 ← buttons, fields, modals
    │   │   ├── banners/api_error_banner.dart        ← top-of-form error banner
    │   │   ├── banners/field_error_text.dart        ← per-field inline message
    │   │   └── paginated_list_view.dart             ← PaginatedListView<T>
    │   └── providers/                               ← theme_notifier, language_state
    │
    └── features/
        ├── auth/                 ← login, register, forgot password, reset, verify-email
        ├── onboarding/           ← splash + first-launch onboarding pages
        ├── app_shell/            ← bottom-nav scaffold (Dashboard/Profile/Settings)
        ├── dashboard/            ← /dashboard/summary consumer
        ├── notifications/        ← bell + list, generic title/body
        ├── profile/              ← edit name/phone/avatar, email verification
        ├── settings/             ← language, dark mode, change pwd, delete acct, about, legal
        ├── legal/                ← cached privacy/terms fetched from /v1/legal/{slug}
        └── items/                ← canonical CRUD example. Copy this whole folder.
```

## 3. Adding a feature (use `items/` as the template)

The `items/` feature is the canonical recipe. To add `posts/`, copy that folder,
rename `Item` → `Post`, and:

1. `data/models/post.dart` — `@JsonSerializable()` class for the resource.
2. `data/sources/posts_api.dart` — `@RestApi()` abstract returning
   `ApiResponse<Post>` or `ApiResponse<List<Post>>`.
3. `data/repositories/posts_repository.dart` — wraps the API. For lookups
   that don't need to surface field-errors, return `Either<Failure, Post>`. For
   upserts, return the raw `ApiResponse<Post>?` so the form can read 422
   errors via `ApiResponse.fieldError(...)`.
4. `data/di/di.dart` — Riverpod `Provider` for the API + repo.
5. `presentation/screens/posts_list_screen.dart` — wrap `PaginatedListView<Post>`.
6. `presentation/screens/post_detail_screen.dart` — show + edit/delete actions.
7. `presentation/screens/post_form_screen.dart` — pass `null` id for create,
   real id for edit. Wire `ApiErrorBanner` + per-field `fieldError(...)`.
8. Register routes in `app_router.dart` + add classes in `app_router.gr.dart`
   (or run `build_runner build` to regenerate `.gr.dart`).

Re-read `lib/src/features/items/**` end-to-end — every pattern the kit
expects is there.

## 4. API contract

The mobile app expects `App\Traits\ApiResponse` shape on every endpoint:

```
{ "success": true, "message": "OK", "data": {...}, "meta": {...}? }
```

Errors:

```
{ "success": false, "message": "...", "errors": { "email": ["..."] }? }
```

`ApiResponse<T>` in `lib/src/core/models/api_response.dart` decodes all four
fields. The Dio refresh interceptor handles 401 → POST `/refresh` → retry.

### Form error pattern (uniform across every form in the kit)

Every form in the kit — login, register, forgot/change password, profile,
items create/edit — drives errors through a single value type, `FormErrors`.
It accepts both a `Failure` (the left side of `Either<Failure, T>` repo
returns) and a raw `ApiResponse?` (for repos that pass the envelope through),
so the screen doesn't care which path the data came from.

The standard recipe:

```dart
FormErrors _errors = FormErrors.empty;

Future<void> _submit() async {
  setState(() => _errors = FormErrors.empty);
  final either = await ref.read(authRepoProvider).login(...);
  if (either.isLeft) {
    // Failure.errors is auto-populated from any 4xx body's `errors` map by
    // Either._handleDioException — no extra plumbing on the repo side.
    setState(() => _errors = FormErrors.fromFailure(either.left));
    return;
  }
  // success path …
}

// Render:
ApiErrorBanner(errors: _errors),                   // top-level message + bulleted field list
TextFieldWidget(controller: _email, labelText: 'Email'),
FieldErrorText(name: 'email', errors: _errors),    // matches the API rule key 1:1
PasswordFieldWidget(controller: _password, labelText: 'Password'),
FieldErrorText(name: 'password', errors: _errors),
```

`FieldErrorText.name` must match the validation rule key on the backend
(`email`, `password_confirmation`, `current_password`, `is_active`, ...).
The mapping is one-to-one with the keys in
`App\Http\Rules\*Rules::baseRules()` — same key, same string, no glue layer.

Client-side checks (a password mismatch, a numeric format, etc.) use the
same widgets via `FormErrors.field('password_confirmation', '...')` or
`FormErrors.fields({ ... })`, so the rendering path stays identical to a
real backend 422.

`OperationInfoModal.showError(...)` is reserved for **non-form** failures —
delete operations, list-load errors, account-delete failures — where there's
nothing to render errors against inline.

### Paginated list pattern

For any Laravel paginator endpoint, drop in `PaginatedListView<T>`:

```dart
PaginatedListView<Item>(
  fetcher: (page) => repo.list(page: page),
  itemBuilder: (ctx, item) => ItemTile(item: item),
  emptyMessage: LocaleKeys.no_items_yet.tr(),
);
```

It handles loading / empty / error states, pull-to-refresh, and
scroll-to-load-more automatically by reading `meta.hasMore`.

## 5. Logging

Use `AppLogger` instead of `print`:

```dart
AppLogger.d('auth', 'login submit: $identifier');
AppLogger.w('dio', '401 on /me, refreshing token');
AppLogger.e('payments', 'checkout failed', error: e, stackTrace: st);
```

Debug builds log everything; release builds only emit warnings + errors.
Flip `AppLogger.debugAlwaysLog = true` early in `main()` to log verbosely on
a staging build.

Dio traffic is logged via the sanitized `DioLoggingInterceptor` — Authorization
headers, refresh tokens, and password fields are redacted before they hit any
log sink.

## 6. Theme & dark mode

Theme tokens live in `lib/src/config/themes/`. `AppTheme.light()` and
`AppTheme.dark()` swap which palette + gradients are mounted on
`AppDesignSystem` (the inherited widget backing `context.colors`, `context.spaces`, etc.).
The user's choice is persisted in `SharedPreferences` via `themeProvider` and
read in `app.dart`:

```dart
final asyncThemeMode = ref.watch(themeProvider);
final themeMode = asyncThemeMode.maybeWhen(
  data: (m) => m == AppThemeMode.dark ? ThemeMode.dark : ThemeMode.light,
  orElse: () => ThemeMode.light,
);
```

The dark palette in `_DarkThemeColors` is a safe default (inverted grey scale,
brand colors unchanged). Tune the individual tokens against your design rather
than ship the auto-inversion to real users.

## 7. Flavors

Three flavors are wired through `flavorizr.yaml`:

| Flavor | App ID | Title |
|---|---|---|
| development | `com.starterkit.mobile.dev` | `[DEV] StarterKit` |
| staging | `com.starterkit.mobile.staging` | `[STAGING] StarterKit` |
| production | `com.starterkit.mobile` | `StarterKit` |

To rename the app: edit `flavorizr.yaml` + `lib/flavors.dart`, then run
`flutter pub run flutter_flavorizr`.

## 8. Legal documents (cached server content)

Privacy Policy and Terms of Service aren't bundled with the app — they're
served from `GET /v1/legal/{slug}` (public, no auth) and cached locally.

How it works:

1. Backend stores rows in `legal_documents` (slug + locale + title + body +
   version). Edit the row in the DB to update; bump the seeder for fresh
   installs.
2. Mobile's `LegalRepository` (in `lib/src/features/legal/`) uses
   stale-while-revalidate:
   - First open: shows the cached copy synchronously if present, then
     fetches fresh content over HTTP.
   - If the server returns a higher `version`, the cache + UI update.
   - If the network fails and a cache exists, the user keeps reading the
     stale copy silently.
   - If the network fails and there's no cache (cold launch offline), a
     retry banner appears.
3. Pull-to-refresh on the legal screen invalidates the cache and re-fetches.

To add another document (cookie policy, EULA, etc.):

1. Insert a row in `legal_documents` for each locale.
2. Add the slug to `LegalSlugs` in `lib/src/features/legal/legal_slugs.dart`.
3. Reuse `_LegalScaffold` — see `legal_screen.dart` for the two existing
   `@RoutePage()` wrappers.

## 9. Account deletion

Settings ▸ Account ▸ Delete account.

Two-step confirmation — a standard "Are you sure?" modal, then a typed
`DELETE` gate — calls `DELETE /v1/me`. The backend revokes all the user's
Sanctum tokens, deletes the user row, and the FE wipes
`flutter_secure_storage`. The user is bounced back to login.

App Store reviewers explicitly look for this flow now (since 2022) — every
auth-bearing app must expose in-app account deletion or face rejection.

## 10. What's intentionally NOT wired

- **Push notifications**: `firebase_messaging` is in `pubspec.yaml` but no
  FCM token registration is implemented. Wire `/me` to accept a `device_token`
  field if/when you need it.
- **Biometric login**: `local_auth` is in `pubspec.yaml`. Add a setting toggle
  + a gate in `splash_screen` to enable.
- **Deep links / push routing**: handle via `auto_route`'s deep-link API in
  `app_router.dart`.
- **Offline cache / connectivity banner**: `connectivity_plus` is a dep, but
  not consumed yet.
- **Crashlytics / Analytics**: drop in `firebase_crashlytics` +
  `firebase_analytics` if you want production observability.

## License

MIT.
