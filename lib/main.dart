import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:router_tutorial/routers/router.dart';
import 'package:router_tutorial/state_management/blocs/connectivity/connectivity_bloc.dart';
import 'package:router_tutorial/state_management/blocs/permission/permission_bloc.dart';
import 'package:router_tutorial/state_management/blocs/permission/permission_event.dart';
import 'package:router_tutorial/state_management/blocs/user/user_bloc.dart';
import 'package:router_tutorial/state_management/blocs/user/user_state.dart';

void main() {
  runApp(const AppBootstrap());
}

class AppBootstrap extends StatelessWidget {
  const AppBootstrap({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc()),
        BlocProvider(create: (_) => PermissionBloc()),
        BlocProvider(create: (_) => ConnectivityBloc(Connectivity())),
      ],
      child: AppListeners(),
    );
  }
}

class AppListeners extends StatelessWidget {
  const AppListeners({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          context.read<PermissionBloc>().add(LoadPermissions(state.user.id));
        }

        if (state is AuthUnauthenticated) {
          context.read<PermissionBloc>().add(ClearPermissions());
        }
      },
      child: const AppView(),
    );
  }
}

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    final permissionBloc = context.read<PermissionBloc>();
    final connectivityBloc = context.read<ConnectivityBloc>();

    return MaterialApp.router(
      routerConfig: createRouter(authBloc, permissionBloc, connectivityBloc),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.teal)),
    );
  }
}
