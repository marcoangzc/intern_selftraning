import 'package:auto_route/auto_route.dart';

import 'app_router.gr.dart';

/// Runs before every guarded route. Not logged in -> send the user to the login page.
class AuthGuard extends AutoRouteGuard {
  AuthGuard({required this.isLoggedIn});

  /// Injected as a function so the guard does not depend on Riverpod directly (easy to test).
  final bool Function() isLoggedIn;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (isLoggedIn()) {
      resolver.next(true);
    } else {
      resolver.redirectUntil(const LoginRoute());
    }
  }
}
