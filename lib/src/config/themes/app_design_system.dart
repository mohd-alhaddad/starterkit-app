import 'package:flutter/material.dart';
import 'package:starterkit_mobile/src/config/themes/app_theme.dart';

class AppDesignSystem extends StatelessWidget {
  const AppDesignSystem({
    required this.appTheme,
    required this.builder,
    super.key,
  });

  final AppTheme appTheme;
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return _InheritedAppTheme(
      appTheme: appTheme,
      child: Builder(builder: builder),
    );
  }

  static AppTheme of(BuildContext context) {
    final inheritedAppTheme = context
        .dependOnInheritedWidgetOfExactType<_InheritedAppTheme>();
    assert(inheritedAppTheme != null, 'No AppTheme found in context');
    return inheritedAppTheme!.appTheme;
  }
}

class _InheritedAppTheme extends InheritedWidget {
  const _InheritedAppTheme({required this.appTheme, required super.child});

  final AppTheme appTheme;

  @override
  bool updateShouldNotify(_InheritedAppTheme oldWidget) =>
      appTheme != oldWidget.appTheme;
}
