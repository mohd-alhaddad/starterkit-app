import 'package:auto_route/auto_route.dart';

class DashboardAction {
  DashboardAction({
    required this.icon,
    required this.title,
    this.route,
    this.pageRouteInfo,
  });

  final String? route;
  final PageRouteInfo? pageRouteInfo;
  final String icon;
  final String title;
}
