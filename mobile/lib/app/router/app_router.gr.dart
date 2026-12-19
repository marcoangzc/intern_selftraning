// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i7;
import 'package:wellness_app/features/auth/presentation/login_page.dart' as _i5;
import 'package:wellness_app/features/checkin/presentation/pages/checkin_page.dart'
    as _i1;
import 'package:wellness_app/features/checkin/presentation/pages/history_page.dart'
    as _i2;
import 'package:wellness_app/features/checkin/presentation/pages/trends_page.dart'
    as _i6;
import 'package:wellness_app/features/home/home_page.dart' as _i3;
import 'package:wellness_app/features/incident/presentation/pages/incident_page.dart'
    as _i4;

/// generated route for
/// [_i1.CheckInPage]
class CheckInRoute extends _i7.PageRouteInfo<void> {
  const CheckInRoute({List<_i7.PageRouteInfo>? children})
    : super(CheckInRoute.name, initialChildren: children);

  static const String name = 'CheckInRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i1.CheckInPage();
    },
  );
}

/// generated route for
/// [_i2.HistoryPage]
class HistoryRoute extends _i7.PageRouteInfo<void> {
  const HistoryRoute({List<_i7.PageRouteInfo>? children})
    : super(HistoryRoute.name, initialChildren: children);

  static const String name = 'HistoryRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i2.HistoryPage();
    },
  );
}

/// generated route for
/// [_i3.HomePage]
class HomeRoute extends _i7.PageRouteInfo<void> {
  const HomeRoute({List<_i7.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i3.HomePage();
    },
  );
}

/// generated route for
/// [_i4.IncidentPage]
class IncidentRoute extends _i7.PageRouteInfo<void> {
  const IncidentRoute({List<_i7.PageRouteInfo>? children})
    : super(IncidentRoute.name, initialChildren: children);

  static const String name = 'IncidentRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i4.IncidentPage();
    },
  );
}

/// generated route for
/// [_i5.LoginPage]
class LoginRoute extends _i7.PageRouteInfo<void> {
  const LoginRoute({List<_i7.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i5.LoginPage();
    },
  );
}

/// generated route for
/// [_i6.TrendsPage]
class TrendsRoute extends _i7.PageRouteInfo<void> {
  const TrendsRoute({List<_i7.PageRouteInfo>? children})
    : super(TrendsRoute.name, initialChildren: children);

  static const String name = 'TrendsRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i6.TrendsPage();
    },
  );
}
