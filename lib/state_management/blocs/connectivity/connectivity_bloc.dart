
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';
import 'dart:io';

part 'connectivity_event.dart';
part 'connectivity_state.dart';


class ConnectivityBloc
    extends Bloc<ConnectivityEvent, ConnectivityState> {
  final Connectivity _connectivity;
  StreamSubscription? _subscription;

  ConnectivityBloc(this._connectivity)
      : super(ConnectivityInitial()) {
    on<ConnectivityCheckRequested>(_onCheck);
    on<ConnectivityChanged>(_onChanged);
    on<ConnectivityRetryRequested>(_onRetry);

    _subscription =
        _connectivity.onConnectivityChanged.listen((_) {
          add(ConnectivityChanged());
        });

    add(ConnectivityCheckRequested());
  }

  Future<void> _onCheck(
      ConnectivityEvent event,
      Emitter<ConnectivityState> emit,
      ) async {
    final hasInternet = await _hasInternetAccess();
    emit(hasInternet
        ? ConnectivityOnline()
        : ConnectivityOffline());
  }

  Future<void> _onChanged(
      ConnectivityChanged event,
      Emitter<ConnectivityState> emit,
      ) async {
    final hasInternet = await _hasInternetAccess();
    emit(hasInternet
        ? ConnectivityOnline()
        : ConnectivityOffline());
  }

  /// 🔥 VRAI test internet
  Future<bool> _hasInternetAccess() async {
    try {
      final result =
      await InternetAddress.lookup('google.com')
          .timeout(const Duration(seconds: 3));
      return result.isNotEmpty &&
          result.first.rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<void> _onRetry(
      ConnectivityRetryRequested event,
      Emitter<ConnectivityState> emit,
      ) async {
    emit(ConnectivityChecking());
    final hasInternet = await _hasInternetAccess();
    emit(hasInternet
        ? ConnectivityOnline()
        : ConnectivityOffline());
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}


