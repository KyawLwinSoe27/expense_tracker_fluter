import 'package:expense_tracker/ui/auth/widgets/login_page.dart';
import 'package:expense_tracker/ui/home/widgets/home_page.dart';
import 'package:go_router/go_router.dart';

import 'routes.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: Routes.home,
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      name: Routes.login,
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    // GoRoute(
    //   name: Routes.dashboard,
    //   path: '/dashboard',
    //   builder: (context, state) => const DashboardPage(),
    // ),
    // GoRoute(
    //   name: Routes.profile,
    //   path: '/profile',
    //   builder: (context, state) => const ProfilePage(),
    // ),
    // GoRoute(
    //   name: Routes.settings,
    //   path: '/settings',
    //   builder: (context, state) => const SettingsPage(),
    // ),
  ],
);
