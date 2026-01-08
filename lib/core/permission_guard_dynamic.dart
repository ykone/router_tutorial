import 'package:router_tutorial/model/user_model.dart';
import 'package:router_tutorial/routers/routes.dart';
import 'package:router_tutorial/state_management/blocs/permission/permission_bloc.dart';
import 'package:router_tutorial/state_management/blocs/permission/permission_state.dart';
import 'package:router_tutorial/state_management/blocs/user/user_bloc.dart';
import 'package:router_tutorial/state_management/blocs/user/user_state.dart';

String? permissionGuard({
  required AuthBloc authBloc,
  required PermissionBloc permissionBloc,
  required Permission permission,
  required String fallback,
}) {
  final authState = authBloc.state;
  final permState = permissionBloc.state;

  // 🔐 pas connecté
  if (authState is! AuthAuthenticated) {
    return Routes.loginPage;
  }

  // ⏳ permissions pas encore chargées
  if (permState is PermissionLoading ||
      permState is PermissionInitial) {
    return Routes.loadingPage;
  }

  // ❌ erreur permissions
  if (permState is PermissionError) {
    return Routes.errorPage;
  }

  // 🚫 permission refusée
  if (permState is PermissionLoaded &&
      !permState.permissions.has(permission)) {
    return fallback;
  }

  return null;
}
