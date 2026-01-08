import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:router_tutorial/core/user_permission.dart';
import 'package:router_tutorial/state_management/blocs/permission/permission_event.dart';
import 'package:router_tutorial/state_management/blocs/permission/permission_state.dart';

class PermissionBloc
    extends Bloc<PermissionEvent, PermissionState> {

  PermissionBloc() : super(PermissionInitial()) {
    on<LoadPermissions>(_onLoad);
    on<ClearPermissions>((_, emit) {
      emit(PermissionInitial());
    });
  }

  Future<void> _onLoad(
      LoadPermissions event,
      Emitter<PermissionState> emit,
      ) async {
    emit(PermissionLoading());

    try {
      // ⚠️ appel API réel ici
      final permissions = null; //await fetchPermissions(event.userId);

      emit(
        PermissionLoaded(
          UserPermissions(permissions),
        ),
      );
    } catch (_) {
      emit(PermissionError());
    }
  }
}
