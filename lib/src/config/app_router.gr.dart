// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i14;
import 'package:flutter/material.dart' as _i15;
import 'package:starterkit_mobile/src/features/app_shell/presentation/screens/app_shell_screen.dart'
    as _i1;
import 'package:starterkit_mobile/src/features/auth/presentation/screens/auth_login_screen.dart'
    as _i2;
import 'package:starterkit_mobile/src/features/auth/presentation/screens/auth_register_screen.dart'
    as _i3;
import 'package:starterkit_mobile/src/features/auth/presentation/screens/forgot_password_screen.dart'
    as _i6;
import 'package:starterkit_mobile/src/features/auth/presentation/screens/reset_password_screen.dart'
    as _i20;
import 'package:starterkit_mobile/src/features/auth/presentation/screens/verify_email_screen.dart'
    as _i21;
import 'package:starterkit_mobile/src/features/dashboard/presentation/screens/dashboard_tab_screen.dart'
    as _i5;
import 'package:starterkit_mobile/src/features/items/presentation/screens/item_detail_screen.dart'
    as _i16;
import 'package:starterkit_mobile/src/features/items/presentation/screens/item_form_screen.dart'
    as _i17;
import 'package:starterkit_mobile/src/features/items/presentation/screens/items_list_screen.dart'
    as _i18;
import 'package:starterkit_mobile/src/features/notifications/presentation/screens/notifications_screen.dart'
    as _i7;
import 'package:starterkit_mobile/src/features/onboarding/presentation/views/screens/onboarding_screen.dart'
    as _i8;
import 'package:starterkit_mobile/src/features/onboarding/presentation/views/screens/splash_screen.dart'
    as _i10;
import 'package:starterkit_mobile/src/features/profile/presentation/screens/profile_tab_screen.dart'
    as _i9;
import 'package:starterkit_mobile/src/features/settings/presentation/screens/change_password_screen.dart'
    as _i4;
import 'package:starterkit_mobile/src/features/settings/presentation/screens/legal_screen.dart'
    as _i19;
import 'package:starterkit_mobile/src/features/settings/presentation/screens/settings_tab_screen.dart'
    as _i13;

/// generated route for
/// [_i1.AppShellScreen]
class AppShellRoute extends _i14.PageRouteInfo<void> {
  const AppShellRoute({List<_i14.PageRouteInfo>? children})
    : super(AppShellRoute.name, initialChildren: children);

  static const String name = 'AppShellRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i1.AppShellScreen();
    },
  );
}

/// generated route for
/// [_i2.AuthLoginScreen]
class AuthLoginRoute extends _i14.PageRouteInfo<void> {
  const AuthLoginRoute({List<_i14.PageRouteInfo>? children})
    : super(AuthLoginRoute.name, initialChildren: children);

  static const String name = 'AuthLoginRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i2.AuthLoginScreen();
    },
  );
}

/// generated route for
/// [_i3.AuthRegisterScreen]
class AuthRegisterRoute extends _i14.PageRouteInfo<void> {
  const AuthRegisterRoute({List<_i14.PageRouteInfo>? children})
    : super(AuthRegisterRoute.name, initialChildren: children);

  static const String name = 'AuthRegisterRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i3.AuthRegisterScreen();
    },
  );
}

/// generated route for
/// [_i4.ChangePasswordScreen]
class ChangePasswordRoute extends _i14.PageRouteInfo<void> {
  const ChangePasswordRoute({List<_i14.PageRouteInfo>? children})
    : super(ChangePasswordRoute.name, initialChildren: children);

  static const String name = 'ChangePasswordRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i4.ChangePasswordScreen();
    },
  );
}

/// generated route for
/// [_i5.DashboardTabScreen]
class DashboardTabRoute extends _i14.PageRouteInfo<void> {
  const DashboardTabRoute({List<_i14.PageRouteInfo>? children})
    : super(DashboardTabRoute.name, initialChildren: children);

  static const String name = 'DashboardTabRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i5.DashboardTabScreen();
    },
  );
}

/// generated route for
/// [_i6.ForgotPasswordScreen]
class ForgotPasswordRoute extends _i14.PageRouteInfo<void> {
  const ForgotPasswordRoute({List<_i14.PageRouteInfo>? children})
    : super(ForgotPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i6.ForgotPasswordScreen();
    },
  );
}

/// generated route for
/// [_i16.ItemDetailScreen]
class ItemDetailRoute extends _i14.PageRouteInfo<ItemDetailRouteArgs> {
  ItemDetailRoute({
    _i15.Key? key,
    required int itemId,
    List<_i14.PageRouteInfo>? children,
  }) : super(
         ItemDetailRoute.name,
         args: ItemDetailRouteArgs(key: key, itemId: itemId),
         initialChildren: children,
       );

  static const String name = 'ItemDetailRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemDetailRouteArgs>();
      return _i16.ItemDetailScreen(key: args.key, itemId: args.itemId);
    },
  );
}

class ItemDetailRouteArgs {
  const ItemDetailRouteArgs({this.key, required this.itemId});

  final _i15.Key? key;
  final int itemId;

  @override
  String toString() => 'ItemDetailRouteArgs{key: $key, itemId: $itemId}';
}

/// generated route for
/// [_i17.ItemFormScreen]
class ItemFormRoute extends _i14.PageRouteInfo<ItemFormRouteArgs> {
  ItemFormRoute({
    _i15.Key? key,
    int? itemId,
    List<_i14.PageRouteInfo>? children,
  }) : super(
         ItemFormRoute.name,
         args: ItemFormRouteArgs(key: key, itemId: itemId),
         initialChildren: children,
       );

  static const String name = 'ItemFormRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ItemFormRouteArgs>(
        orElse: () => const ItemFormRouteArgs(),
      );
      return _i17.ItemFormScreen(key: args.key, itemId: args.itemId);
    },
  );
}

class ItemFormRouteArgs {
  const ItemFormRouteArgs({this.key, this.itemId});

  final _i15.Key? key;
  final int? itemId;

  @override
  String toString() => 'ItemFormRouteArgs{key: $key, itemId: $itemId}';
}

/// generated route for
/// [_i18.ItemsListScreen]
class ItemsListRoute extends _i14.PageRouteInfo<void> {
  const ItemsListRoute({List<_i14.PageRouteInfo>? children})
    : super(ItemsListRoute.name, initialChildren: children);

  static const String name = 'ItemsListRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i18.ItemsListScreen();
    },
  );
}

/// generated route for
/// [_i7.NotificationsScreen]
class NotificationsRoute extends _i14.PageRouteInfo<void> {
  const NotificationsRoute({List<_i14.PageRouteInfo>? children})
    : super(NotificationsRoute.name, initialChildren: children);

  static const String name = 'NotificationsRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i7.NotificationsScreen();
    },
  );
}

/// generated route for
/// [_i8.OnboardingScreen]
class OnboardingRoute extends _i14.PageRouteInfo<void> {
  const OnboardingRoute({List<_i14.PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i8.OnboardingScreen();
    },
  );
}

/// generated route for
/// [_i9.ProfileTabScreen]
class ProfileTabRoute extends _i14.PageRouteInfo<void> {
  const ProfileTabRoute({List<_i14.PageRouteInfo>? children})
    : super(ProfileTabRoute.name, initialChildren: children);

  static const String name = 'ProfileTabRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i9.ProfileTabScreen();
    },
  );
}

/// generated route for
/// [_i13.SettingsTabScreen]
class SettingsTabRoute extends _i14.PageRouteInfo<void> {
  const SettingsTabRoute({List<_i14.PageRouteInfo>? children})
    : super(SettingsTabRoute.name, initialChildren: children);

  static const String name = 'SettingsTabRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i13.SettingsTabScreen();
    },
  );
}

/// generated route for
/// [_i19.PrivacyPolicyScreen]
class PrivacyPolicyRoute extends _i14.PageRouteInfo<void> {
  const PrivacyPolicyRoute({List<_i14.PageRouteInfo>? children})
    : super(PrivacyPolicyRoute.name, initialChildren: children);

  static const String name = 'PrivacyPolicyRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i19.PrivacyPolicyScreen();
    },
  );
}

/// generated route for
/// [_i19.TermsOfServiceScreen]
class TermsOfServiceRoute extends _i14.PageRouteInfo<void> {
  const TermsOfServiceRoute({List<_i14.PageRouteInfo>? children})
    : super(TermsOfServiceRoute.name, initialChildren: children);

  static const String name = 'TermsOfServiceRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i19.TermsOfServiceScreen();
    },
  );
}

/// generated route for
/// [_i20.ResetPasswordScreen]
class ResetPasswordRoute extends _i14.PageRouteInfo<ResetPasswordRouteArgs> {
  ResetPasswordRoute({
    _i15.Key? key,
    required String token,
    required String email,
    List<_i14.PageRouteInfo>? children,
  }) : super(
         ResetPasswordRoute.name,
         args: ResetPasswordRouteArgs(key: key, token: token, email: email),
         initialChildren: children,
       );

  static const String name = 'ResetPasswordRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      // Deep-link entry: build args from query params if no typed args
      // were passed at navigation time (i.e. the user arrived via
      // `/reset-password?token=...&email=...` from an email).
      final q = data.queryParams;
      final args = data.argsAs<ResetPasswordRouteArgs>(
        orElse: () => ResetPasswordRouteArgs(
          token: q.getString('token', ''),
          email: q.getString('email', ''),
        ),
      );
      return _i20.ResetPasswordScreen(
        key: args.key,
        token: args.token,
        email: args.email,
      );
    },
  );
}

class ResetPasswordRouteArgs {
  const ResetPasswordRouteArgs({
    this.key,
    required this.token,
    required this.email,
  });

  final _i15.Key? key;
  final String token;
  final String email;

  @override
  String toString() =>
      'ResetPasswordRouteArgs{key: $key, token: $token, email: $email}';
}

/// generated route for
/// [_i21.VerifyEmailScreen]
class VerifyEmailRoute extends _i14.PageRouteInfo<VerifyEmailRouteArgs> {
  VerifyEmailRoute({
    _i15.Key? key,
    required String id,
    required String hash,
    required String signature,
    required String expires,
    List<_i14.PageRouteInfo>? children,
  }) : super(
         VerifyEmailRoute.name,
         args: VerifyEmailRouteArgs(
           key: key,
           id: id,
           hash: hash,
           signature: signature,
           expires: expires,
         ),
         initialChildren: children,
       );

  static const String name = 'VerifyEmailRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      // Deep-link entry — see ResetPasswordRoute above for the same pattern.
      final q = data.queryParams;
      final args = data.argsAs<VerifyEmailRouteArgs>(
        orElse: () => VerifyEmailRouteArgs(
          id: q.getString('id', ''),
          hash: q.getString('hash', ''),
          signature: q.getString('signature', ''),
          expires: q.getString('expires', ''),
        ),
      );
      return _i21.VerifyEmailScreen(
        key: args.key,
        id: args.id,
        hash: args.hash,
        signature: args.signature,
        expires: args.expires,
      );
    },
  );
}

class VerifyEmailRouteArgs {
  const VerifyEmailRouteArgs({
    this.key,
    required this.id,
    required this.hash,
    required this.signature,
    required this.expires,
  });

  final _i15.Key? key;
  final String id;
  final String hash;
  final String signature;
  final String expires;

  @override
  String toString() =>
      'VerifyEmailRouteArgs{key: $key, id: $id, hash: $hash, signature: $signature, expires: $expires}';
}

/// generated route for
/// [_i10.SplashScreen]
class SplashRoute extends _i14.PageRouteInfo<void> {
  const SplashRoute({List<_i14.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i10.SplashScreen();
    },
  );
}
