

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:router_tutorial/state_management/blocs/user/user_event.dart';
import 'package:router_tutorial/state_management/blocs/user/user_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<LoginRequested>((event, emit) {
      emit(AuthAuthenticated(event.user));
    });

    on<LogoutRequested>((event, emit) {
      emit(AuthUnauthenticated());
    });
  }
}
