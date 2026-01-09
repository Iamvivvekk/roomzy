import 'package:go_router/go_router.dart';
import "package:roomzy/core/config/route/route_names.dart";
import 'package:roomzy/features/auth/presentation/pages/login_page.dart';
import 'package:roomzy/features/auth/presentation/pages/signup_page.dart';
import 'package:roomzy/features/auth/presentation/pages/splash.dart';
import 'package:roomzy/features/home/presentation/pages/home_screen.dart';
import 'package:roomzy/features/search/presentation/pages/search_page.dart';

class AppRoutes {
  static final router = GoRouter(
    initialLocation: "/splash",
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: "/splash",
        name: RouteNames.splash,
        builder: (context, state) => SplashPage(),
      ),
      GoRoute(
        path: "/auth/login",
        name: RouteNames.login,
        builder: (context, state) => LoginPage(),
      ),
      GoRoute(
        path: "/auth/signup",
        name: RouteNames.signup,
        builder: (context, state) => SignupPage(),
      ),
      GoRoute(
        path: "/",
        name: RouteNames.home,
        builder: (context, state) => HomePage(),
      ),
      GoRoute(
        path: "/search",
        name: RouteNames.search,
        builder: (context, state) => SearchPage(),
      ),
    ],
  );
}
