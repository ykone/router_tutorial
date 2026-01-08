part of 'connectivity_bloc.dart';

abstract class ConnectivityEvent {}

class ConnectivityCheckRequested extends ConnectivityEvent {}
class ConnectivityChanged extends ConnectivityEvent {}
class ConnectivityRetryRequested extends ConnectivityEvent {}

