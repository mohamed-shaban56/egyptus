abstract class AuthState {}

class AuthStateLoading extends AuthState {}

class AuthStateInitial extends AuthState {}

class AuthStateSuccess extends AuthState {
  Map<String, dynamic> response;
  AuthStateSuccess({required this.response});
}

class AuthStateFailure extends AuthState {
  String error;
  AuthStateFailure({required this.error});
}
