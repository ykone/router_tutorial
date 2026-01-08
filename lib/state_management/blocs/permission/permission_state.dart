import 'package:router_tutorial/core/user_permission.dart';

abstract class PermissionState {}

class PermissionInitial extends PermissionState {}

class PermissionLoading extends PermissionState {}

class PermissionLoaded extends PermissionState {
  final UserPermissions permissions;
  PermissionLoaded(this.permissions);
}

class PermissionError extends PermissionState {}
