import 'package:router_tutorial/model/user_model.dart';

abstract class AuthEvent {}

class LoginRequested extends AuthEvent {
  final User user;
  LoginRequested(this.user);
}

class LogoutRequested extends AuthEvent {}
