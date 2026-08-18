import '../data/model/auth_models.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthLoginSuccess extends AuthState {
  final LoginResponse loginResponse;
  AuthLoginSuccess({required this.loginResponse});
}

class AuthProfileSuccess extends AuthState {
  final ProfileResponse profileResponse;
  AuthProfileSuccess({required this.profileResponse});
}

class AuthLogoutSuccess extends AuthState {}

class AuthFailure extends AuthState {
  final String error;
  AuthFailure(this.error);
}
