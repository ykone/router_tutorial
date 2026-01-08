abstract class PermissionEvent {}

class LoadPermissions extends PermissionEvent {
  final String userId;
  LoadPermissions(this.userId);
}

class ClearPermissions extends PermissionEvent {}
