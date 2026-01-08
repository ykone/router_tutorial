
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:router_tutorial/core/helper_guard.dart';
import 'package:router_tutorial/core/permission_guard_dynamic.dart';
import 'package:router_tutorial/layouts/layout_scaffold_admin.dart';
import 'package:router_tutorial/pages/admin/admin_profile_page.dart';
import 'package:router_tutorial/pages/admin/client_page.dart';
import 'package:router_tutorial/pages/admin/dashboard_page.dart';
import 'package:router_tutorial/pages/admin/settings_page.dart';
import 'package:router_tutorial/pages/explore_page.dart';
import 'package:router_tutorial/pages/forbidden_page.dart';
import 'package:router_tutorial/pages/home_page.dart';
import 'package:router_tutorial/layouts/layout_scaffold_client.dart';
import 'package:router_tutorial/pages/loading_page.dart';
import 'package:router_tutorial/pages/login_page.dart';
import 'package:router_tutorial/pages/offline_page.dart';
import 'package:router_tutorial/pages/profile_page.dart';
import 'package:router_tutorial/routers/router_auth_refresh.dart';
import 'package:router_tutorial/routers/routes.dart';
import 'package:router_tutorial/pages/settings_page.dart';
import 'package:router_tutorial/state_management/blocs/connectivity/connectivity_bloc.dart';
import 'package:router_tutorial/state_management/blocs/permission/permission_bloc.dart';
import 'package:router_tutorial/state_management/blocs/user/user_bloc.dart';
import 'package:router_tutorial/state_management/blocs/user/user_state.dart';
import 'package:router_tutorial/model/user_model.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

GoRouter createRouter(AuthBloc authBloc, PermissionBloc permissionBloc, ConnectivityBloc connectivityBloc) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: Routes.loginPage,

    refreshListenable: GoRouterAuthRefresh(
      authBloc.stream,
      connectivityBloc.stream,
    ),

    redirect: (context, state) async {
      final authState = authBloc.state;
      final connState = connectivityBloc.state;
      final location = state.uri.path;

      final isConnReady = connState is! ConnectivityInitial;

      final isLoggingIn = location == Routes.loginPage;
      final isAdminRoute = location.startsWith('/admin');
      final isOnOffline = location == Routes.offlinePage;

      final isOffline = connState is ConnectivityOffline;

      if (isOffline && !isOnOffline) return Routes.offlinePage;
      if (!isOffline && authState is AuthUnauthenticated && authState is! AuthInitial) return Routes.loginPage;
      if (!isOffline && authState is! AuthUnauthenticated && (authState is! AuthInitial || isOnOffline)) return Routes.homePage;

      // 🔐 Pas connecté
      if (authState is AuthUnauthenticated ||
          authState is AuthInitial) {
        return isLoggingIn ? null : Routes.loginPage;
      }

      // ✅ Connecté
      if (authState is AuthAuthenticated) {
        final isAdmin = authState.user.role == UserRole.admin;

        if (isLoggingIn) {
          return isAdmin
              ? Routes.adminDashboardPage
              : Routes.homePage;
        }

        if (!isAdmin && isAdminRoute) {
          return Routes.homePage;
        }

        if (isAdmin && !isAdminRoute) {
          return Routes.adminDashboardPage;
        }
      }

      return null;
    },

    routes: [
      /// 🔑 LOGIN
      GoRoute(
        path: Routes.loginPage,
        builder: (_, __) => const LoginPage(),
      ),

      GoRoute(
        path: Routes.loadingPage,
        builder: (_, __) => const LoadingPage(),
      ),

      GoRoute(
        path: Routes.errorPage,
        builder: (_, __) => const ForbiddenPage(),
      ),

      GoRoute(
          path: Routes.offlinePage,
          builder: (_, _) => const OfflinePage()),

      /*GoRoute(
        path: 'profile/:id',
        redirect: (_, state) {
          final authState = authBloc.state;
          final requestedId = state.pathParameters['id'];

          if (authState is! AuthAuthenticated) {
            return Routes.loginPage;
          }

          if (authState.user.id != requestedId) {
            return Routes.homePage;
          }

          return null;
        },
        builder: (_, state) => ProfilePage(
          userId: state.pathParameters['id']!,
        ),
      ),*/

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => LayoutScaffoldClient(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: Routes.homePage, builder: (context, state) => const HomePage()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: Routes.explorePage, builder: (context, state) => const ExplorePage()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                  path: Routes.settingsPage,
                  builder: (context, state) => const SettingsPage(),
                  routes: [
                    GoRoute(
                      path: Routes.profilePage,
                      builder: (context, state) => ProfilePage(
                        user: state.extra as User,
                      ),)
                  ]
              ),
            ],
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => LayoutScaffoldAdmin(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: Routes.adminDashboardPage, builder: (context, state) => const DashboardPage()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              // Route avec permission : guard
              GoRoute(
                  path: Routes.adminClientsPage,
                  redirect: (context, state) => requirePermission(
                      authBloc: authBloc,
                      permission: Permission.manageUsers,
                      fallbackRoute: Routes.adminDashboardPage, // ou une autre page
                  ),
                  builder: (_, _) => const ClientPage()), //builder: (context, state) => const ClientPage()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                  path: Routes.adminSettingsPage,
                  redirect: (_, __) => permissionGuard(
                    authBloc: authBloc,
                    permissionBloc: permissionBloc,
                    permission: Permission.editSettings,
                    fallback: Routes.adminDashboardPage,
                  ),
                  builder: (context, state) => const AdminSettingsPage(),
                  routes: [
                    GoRoute(
                      path: Routes.adminProfilePage,
                      builder: (context, state) => AdminProfilePage(
                        user: state.extra as User,
                      ),)
                  ]
              ),
            ],
          ),
        ],
      )
    ],
    errorPageBuilder: (context, state) => MaterialPage(
      child: Scaffold(
        body: Center(child: Text("Page n'existe pas", style: TextStyle(color: Colors.black)),),
      ),
    ),
  );
}
