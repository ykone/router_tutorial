

import 'package:router_tutorial/model/user_model.dart';
import 'package:router_tutorial/routers/routes.dart';
import 'package:router_tutorial/state_management/blocs/user/user_bloc.dart';
import 'package:router_tutorial/state_management/blocs/user/user_state.dart';

String? requirePermission({
  required AuthBloc authBloc,
  required Permission permission,
  required String fallbackRoute,
}) {
  final state = authBloc.state;

  if (state is! AuthAuthenticated) {
    return Routes.loginPage;
  }

  if (!state.user.permissions.contains(permission)) {
    return fallbackRoute;
  }

  return null;
}
