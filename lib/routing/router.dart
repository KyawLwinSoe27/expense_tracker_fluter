import 'package:expense_tracker/ui/auth/screens/login_entry.dart';
import 'package:expense_tracker/ui/home/screens/home_entry.dart';
import 'package:go_router/go_router.dart';

import 'routes.dart';

final GoRouter router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      name: Routes.home,
      path: '/',
      builder: (context, state) => const HomeEntry(),
    ),
    GoRoute(
      name: Routes.login,
      path: '/login',
      builder: (context, state) => const LoginEntry(),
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
