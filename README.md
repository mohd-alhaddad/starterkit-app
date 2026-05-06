# Olfa Mobile App

A Flutter app for iOS + Android. Talks to the Laravel API at `support-api.on-forge.com`.

This is the **short** README — enough to be productive in your first hour. (For deep details, ask in the team chat.)

---

## 1. Run it

```bash
flutter pub get                                              # install packages
dart run build_runner build --delete-conflicting-outputs     # generate code
flutter run --flavor development -t lib/main_development.dart
```

If you change `.env`, models, or routes → re-run `build_runner build`.
If something feels off → `flutter clean` then repeat.

The API base URL lives in `.env` (`BASE_URL=...`). Default is the production server.

---

## 2. Folder layout

```
lib/
├── main.dart, app.dart           ← entry point + theme
├── env/                          ← .env values (BASE_URL)
│
└── src/
    ├── config/
    │   ├── app_router.dart       ← every screen, registered here
    │   └── themes/               ← brand colors, spacing, fonts
    │
    ├── core/                     ← shared everywhere
    │   ├── widgets/              ← buttons, fields, modals you'll reuse
    │   └── network/              ← dio + auth interceptor
    │
    └── features/                 ← one folder per feature, all the same shape
        ├── auth/
        ├── dashboard/
        ├── contributions/
        ├── payments/
        ├── notifications/
        ├── qr_scan/
        ├── acknowledgments/
        ├── profile/
        └── app_shell/            ← bottom nav with 4 tabs
```

Every feature folder has the same 3-layer shape. Once you know one, you know them all:

```
features/<x>/
├── data/
│   ├── sources/<x>_api.dart      ← Retrofit HTTP client
│   ├── repositories/             ← wraps the api, returns Either<Failure, T>
│   └── models/                   ← JSON ↔ Dart classes
└── presentation/
    ├── providers/                ← Riverpod state (FutureProvider, etc.)
    └── screens/                  ← UI widgets
```

---

## 3. Three concepts you must know

### Widgets
Anything you see on screen is a Widget. Screens are Widgets. Buttons are Widgets. Pages compose smaller Widgets like LEGO. There are two kinds:
- **Stateless** — pure: same input, same output.
- **Stateful** / **ConsumerStatefulWidget** — has memory (form input, animations, etc.).

### Riverpod (state)
- `ref.watch(someProvider)` in `build()` → "rebuild me when this changes".
- `ref.read(someProvider)` in event handlers → read once.
- `ref.invalidate(someProvider)` → force a refresh (after creating/editing data).

Most providers are `FutureProvider.autoDispose<T>` — async fetch that cancels itself when the screen leaves.

### auto_route (navigation)
```dart
context.pushRoute(ContributionDetailRoute(contributionId: 5));   // forward
context.popX();                                                  // back
context.replaceAllX([const AuthLoginRoute()]);                   // logout
```

Routes are typed — you can't pass the wrong argument.

---

## 4. How a tap turns into a screen change

```
Tap button
   ↓
Screen calls ref.read(...).method() OR pushes a route
   ↓
Provider/Repository runs
   ↓
Repository calls Retrofit API (auto-attaches Bearer token)
   ↓
Backend returns JSON
   ↓
Either<Failure, T> resolves
   ↓
Provider's AsyncValue flips to data
   ↓
ref.watch() in the screen rebuilds
   ↓
User sees new state
```

That's the entire pattern. Memorize it.

---

## 5. Things you'll do every day

| Task | How |
|---|---|
| Add a new translation string | Edit `assets/translations/ar.json` AND `en.json` AND add the key to `lib/generated/codegen_loader.g.dart`. Use `LocaleKeys.foo.tr()` in widgets |
| Change the brand color | Edit `lib/src/config/themes/colors/app_colors.dart` — `primary_500` is the main one |
| Use a spacing/corner/font token | `context.spaces.spacing400`, `context.corners.lg`, `context.textStyles.bodyMdMedium14` |
| Use scaled sizes | `16.h` (height), `8.w` (width), `20.r` (radius). NEVER hardcode raw numbers |
| Use directional padding | `EdgeInsetsDirectional.all(...)` — NOT `EdgeInsets.all(...)` (RTL safe) |
| Show a confirmation dialog | `ConfirmModal.show(context, title: ..., subTitle: ...)` |
| Show success/error feedback | `OperationInfoModal.showSuccess(...)` / `.showError(...)` |
| Refresh a list after a mutation | `ref.invalidate(somethingProvider)` |
| Force the app to log out | `ref.read(sessionStateProvider.notifier).logout()` |

---

## 6. When something breaks

| Symptom | Where to look first |
|---|---|
| API call returns 401 even after login | `features/auth/data/models/jwt.dart` — make sure `accessToken` maps to JSON key `token` |
| Validation errors don't show | `core/either/either.dart` — `_handleDioException` parses the `errors` map |
| New translation key crashes build | Duplicate `static const` in `codegen_loader.g.dart` — search for it first |
| Black/empty shimmer placeholders | Skeletonizer config in `lib/src/config/themes/app_theme.dart` |
| Provider rebuilds forever | You're calling `ref.read` inside a state-mutating closure that fires every build — move it into `initState` or an event handler |
| Camera doesn't appear | `features/qr_scan/.../qr_scan_screen.dart` — uninstall the app and reinstall to reset permissions |
| `flutter run` says "log reader stopped" | App crashed on launch. Open it manually and check `adb logcat` |

---

## 7. Adding a new screen — 5 steps

1. **API source** — `features/<x>/data/sources/<x>_api.dart` (Retrofit `@RestApi()` interface).
2. **Repository** — wraps the API, returns `Either<Failure, T>`.
3. **Provider** — `FutureProvider.autoDispose<T>` that calls the repo.
4. **Screen** — annotate with `@RoutePage()`, `ref.watch()` the provider, render `.when(loading, error, data)`.
5. **Route** — add `AutoRoute(page: XxxRoute.page)` to `app_router.dart`, then run `build_runner build`.

That's it. Same recipe, every time.

---

## 8. Files to read in order on day one

1. `lib/main.dart` + `lib/app.dart` — entry
2. `lib/src/config/app_router.dart` — list of every screen
3. `lib/src/features/auth/presentation/screens/auth_login_screen.dart` — full simple screen
4. `lib/src/features/auth/data/repositories/auth_repository.dart` — what a repo looks like
5. `lib/src/features/dashboard/presentation/screens/dashboard_tab_screen.dart` — non-trivial screen with animations + multiple providers
6. `lib/src/core/widgets/widgets.dart` — barrel of every shared widget you can import

Don't try to read everything. The codebase is the same 5-step pattern from §7 repeated across features.

---

## 9. Cheat sheet of commands

| | |
|---|---|
| Install packages | `flutter pub get` |
| Generate code | `dart run build_runner build --delete-conflicting-outputs` |
| Static analysis | `flutter analyze` |
| Run on a device | `flutter run --flavor development -t lib/main_development.dart` |
| Build debug APK | `flutter build apk --debug --target-platform android-arm64` |
| Build release APK | `flutter build apk --release` |
| Reset everything | `flutter clean && flutter pub get && dart run build_runner build --delete-conflicting-outputs` |

---

That's the whole map. Welcome aboard.
