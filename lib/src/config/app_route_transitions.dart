import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

Widget slideFadeTransitionBuilder(
  BuildContext context,
  Animation<double> primary,
  Animation<double> secondary,
  Widget child,
) {
  final directionality = Directionality.of(context);
  final beginOffset = directionality == TextDirection.rtl
      ? const Offset(-0.12, 0)
      : const Offset(0.12, 0);
  return FadeTransition(
    opacity: primary,
    child: SlideTransition(
      position: Tween<Offset>(begin: beginOffset, end: Offset.zero).animate(
        CurvedAnimation(parent: primary, curve: Curves.easeOutCubic),
      ),
      child: child,
    ),
  );
}

RouteType get appSlideFadeRoute => RouteType.custom(
  transitionsBuilder: slideFadeTransitionBuilder,
  durationInMilliseconds: 300,
  reverseDurationInMilliseconds: 220,
);

Widget zeroTransitionBuilder(
  BuildContext context,
  Animation<double> primary,
  Animation<double> secondary,
  Widget child,
) =>
    child;

RouteType get noTransition => RouteType.custom(
  transitionsBuilder: zeroTransitionBuilder,
  durationInMilliseconds: 0,
  reverseDurationInMilliseconds: 0,
);
