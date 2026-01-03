abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthUserSuccess extends AuthState {
  final String userId;
  final String validity;
  AuthUserSuccess({required this.userId, required this.validity});
}

class AuthAdminSuccess extends AuthState {
  final String adminId;
  AuthAdminSuccess({required this.adminId});
}

class AuthFailure extends AuthState {
  final String error;
  AuthFailure(this.error);
}
