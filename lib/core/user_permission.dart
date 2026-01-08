import 'package:router_tutorial/model/user_model.dart';

class UserPermissions {
  final Set<Permission> permissions;
  const UserPermissions(this.permissions);

  bool has(Permission p) => permissions.contains(p);
}
