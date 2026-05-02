// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i17;
import 'package:flutter/material.dart' as _i18;
import 'package:starterkit/src/features/acknowledgments/presentation/screens/acknowledgments_tab_screen.dart'
    as _i1;
import 'package:starterkit/src/features/app_shell/presentation/screens/app_shell_screen.dart'
    as _i2;
import 'package:starterkit/src/features/auth/presentation/screens/auth_login_screen.dart'
    as _i3;
import 'package:starterkit/src/features/auth/presentation/screens/auth_register_screen.dart'
    as _i4;
import 'package:starterkit/src/features/auth/presentation/screens/forgot_password_screen.dart'
    as _i9;
import 'package:starterkit/src/features/contributions/presentation/screens/contribution_create_screen.dart'
    as _i5;
import 'package:starterkit/src/features/contributions/presentation/screens/contribution_detail_screen.dart'
    as _i6;
import 'package:starterkit/src/features/contributions/presentation/screens/contributions_tab_screen.dart'
    as _i7;
import 'package:starterkit/src/features/dashboard/presentation/screens/dashboard_tab_screen.dart'
    as _i8;
import 'package:starterkit/src/features/notifications/presentation/screens/notifications_screen.dart'
    as _i10;
import 'package:starterkit/src/features/onboarding/presentation/views/screens/onboarding_screen.dart'
    as _i11;
import 'package:starterkit/src/features/onboarding/presentation/views/screens/splash_screen.dart'
    as _i16;
import 'package:starterkit/src/features/payments/presentation/screens/payment_create_screen.dart'
    as _i12;
import 'package:starterkit/src/features/payments/presentation/screens/payment_detail_screen.dart'
    as _i13;
import 'package:starterkit/src/features/profile/presentation/screens/profile_tab_screen.dart'
    as _i14;
import 'package:starterkit/src/features/qr_scan/presentation/screens/qr_scan_screen.dart'
    as _i15;

/// generated route for
/// [_i1.AcknowledgmentsTabScreen]
class AcknowledgmentsTabRoute extends _i17.PageRouteInfo<void> {
  const AcknowledgmentsTabRoute({List<_i17.PageRouteInfo>? children})
    : super(AcknowledgmentsTabRoute.name, initialChildren: children);

  static const String name = 'AcknowledgmentsTabRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i1.AcknowledgmentsTabScreen();
    },
  );
}

/// generated route for
/// [_i2.AppShellScreen]
class AppShellRoute extends _i17.PageRouteInfo<void> {
  const AppShellRoute({List<_i17.PageRouteInfo>? children})
    : super(AppShellRoute.name, initialChildren: children);

  static const String name = 'AppShellRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i2.AppShellScreen();
    },
  );
}

/// generated route for
/// [_i3.AuthLoginScreen]
class AuthLoginRoute extends _i17.PageRouteInfo<void> {
  const AuthLoginRoute({List<_i17.PageRouteInfo>? children})
    : super(AuthLoginRoute.name, initialChildren: children);

  static const String name = 'AuthLoginRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i3.AuthLoginScreen();
    },
  );
}

/// generated route for
/// [_i4.AuthRegisterScreen]
class AuthRegisterRoute extends _i17.PageRouteInfo<void> {
  const AuthRegisterRoute({List<_i17.PageRouteInfo>? children})
    : super(AuthRegisterRoute.name, initialChildren: children);

  static const String name = 'AuthRegisterRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i4.AuthRegisterScreen();
    },
  );
}

/// generated route for
/// [_i5.ContributionCreateScreen]
class ContributionCreateRoute extends _i17.PageRouteInfo<void> {
  const ContributionCreateRoute({List<_i17.PageRouteInfo>? children})
    : super(ContributionCreateRoute.name, initialChildren: children);

  static const String name = 'ContributionCreateRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i5.ContributionCreateScreen();
    },
  );
}

/// generated route for
/// [_i6.ContributionDetailScreen]
class ContributionDetailRoute
    extends _i17.PageRouteInfo<ContributionDetailRouteArgs> {
  ContributionDetailRoute({
    required int contributionId,
    _i18.Key? key,
    List<_i17.PageRouteInfo>? children,
  }) : super(
         ContributionDetailRoute.name,
         args: ContributionDetailRouteArgs(
           contributionId: contributionId,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ContributionDetailRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ContributionDetailRouteArgs>();
      return _i6.ContributionDetailScreen(
        contributionId: args.contributionId,
        key: args.key,
      );
    },
  );
}

class ContributionDetailRouteArgs {
  const ContributionDetailRouteArgs({required this.contributionId, this.key});

  final int contributionId;

  final _i18.Key? key;

  @override
  String toString() {
    return 'ContributionDetailRouteArgs{contributionId: $contributionId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ContributionDetailRouteArgs) return false;
    return contributionId == other.contributionId && key == other.key;
  }

  @override
  int get hashCode => contributionId.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i7.ContributionsTabScreen]
class ContributionsTabRoute extends _i17.PageRouteInfo<void> {
  const ContributionsTabRoute({List<_i17.PageRouteInfo>? children})
    : super(ContributionsTabRoute.name, initialChildren: children);

  static const String name = 'ContributionsTabRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i7.ContributionsTabScreen();
    },
  );
}

/// generated route for
/// [_i8.DashboardTabScreen]
class DashboardTabRoute extends _i17.PageRouteInfo<void> {
  const DashboardTabRoute({List<_i17.PageRouteInfo>? children})
    : super(DashboardTabRoute.name, initialChildren: children);

  static const String name = 'DashboardTabRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i8.DashboardTabScreen();
    },
  );
}

/// generated route for
/// [_i9.ForgotPasswordScreen]
class ForgotPasswordRoute extends _i17.PageRouteInfo<void> {
  const ForgotPasswordRoute({List<_i17.PageRouteInfo>? children})
    : super(ForgotPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i9.ForgotPasswordScreen();
    },
  );
}

/// generated route for
/// [_i10.NotificationsScreen]
class NotificationsRoute extends _i17.PageRouteInfo<void> {
  const NotificationsRoute({List<_i17.PageRouteInfo>? children})
    : super(NotificationsRoute.name, initialChildren: children);

  static const String name = 'NotificationsRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i10.NotificationsScreen();
    },
  );
}

/// generated route for
/// [_i11.OnboardingScreen]
class OnboardingRoute extends _i17.PageRouteInfo<void> {
  const OnboardingRoute({List<_i17.PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i11.OnboardingScreen();
    },
  );
}

/// generated route for
/// [_i12.PaymentCreateScreen]
class PaymentCreateRoute extends _i17.PageRouteInfo<PaymentCreateRouteArgs> {
  PaymentCreateRoute({
    required int contributionId,
    _i18.Key? key,
    List<_i17.PageRouteInfo>? children,
  }) : super(
         PaymentCreateRoute.name,
         args: PaymentCreateRouteArgs(contributionId: contributionId, key: key),
         initialChildren: children,
       );

  static const String name = 'PaymentCreateRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentCreateRouteArgs>();
      return _i12.PaymentCreateScreen(
        contributionId: args.contributionId,
        key: args.key,
      );
    },
  );
}

class PaymentCreateRouteArgs {
  const PaymentCreateRouteArgs({required this.contributionId, this.key});

  final int contributionId;

  final _i18.Key? key;

  @override
  String toString() {
    return 'PaymentCreateRouteArgs{contributionId: $contributionId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PaymentCreateRouteArgs) return false;
    return contributionId == other.contributionId && key == other.key;
  }

  @override
  int get hashCode => contributionId.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i13.PaymentDetailScreen]
class PaymentDetailRoute extends _i17.PageRouteInfo<PaymentDetailRouteArgs> {
  PaymentDetailRoute({
    required int paymentId,
    _i18.Key? key,
    List<_i17.PageRouteInfo>? children,
  }) : super(
         PaymentDetailRoute.name,
         args: PaymentDetailRouteArgs(paymentId: paymentId, key: key),
         initialChildren: children,
       );

  static const String name = 'PaymentDetailRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentDetailRouteArgs>();
      return _i13.PaymentDetailScreen(paymentId: args.paymentId, key: args.key);
    },
  );
}

class PaymentDetailRouteArgs {
  const PaymentDetailRouteArgs({required this.paymentId, this.key});

  final int paymentId;

  final _i18.Key? key;

  @override
  String toString() {
    return 'PaymentDetailRouteArgs{paymentId: $paymentId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PaymentDetailRouteArgs) return false;
    return paymentId == other.paymentId && key == other.key;
  }

  @override
  int get hashCode => paymentId.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i14.ProfileTabScreen]
class ProfileTabRoute extends _i17.PageRouteInfo<void> {
  const ProfileTabRoute({List<_i17.PageRouteInfo>? children})
    : super(ProfileTabRoute.name, initialChildren: children);

  static const String name = 'ProfileTabRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i14.ProfileTabScreen();
    },
  );
}

/// generated route for
/// [_i15.QrScanScreen]
class QrScanRoute extends _i17.PageRouteInfo<void> {
  const QrScanRoute({List<_i17.PageRouteInfo>? children})
    : super(QrScanRoute.name, initialChildren: children);

  static const String name = 'QrScanRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i15.QrScanScreen();
    },
  );
}

/// generated route for
/// [_i16.SplashScreen]
class SplashRoute extends _i17.PageRouteInfo<void> {
  const SplashRoute({List<_i17.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i16.SplashScreen();
    },
  );
}
