import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<LoginEvent>(_onLogin);
    on<GetProfileEvent>(_onGetProfile);
    on<LogoutEvent>(_onLogout);
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result = await repository.login(event.email, event.password);
      
      if (result.accessToken != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', result.accessToken!);
        emit(AuthLoginSuccess(loginResponse: result));
      } else {
        final errorMessage = result.message ?? 'Failed to login: No access token received.';
        emit(AuthFailure(errorMessage));
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onGetProfile(GetProfileEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');
      
      if (token == null || token.isEmpty) {
        emit(AuthFailure('No token found'));
        return;
      }

      final result = await repository.getProfile(token);
      emit(AuthProfileSuccess(profileResponse: result));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');
      
      if (token != null && token.isNotEmpty) {
        await repository.logout(token);
      }
      
      await prefs.remove('access_token');
      emit(AuthLogoutSuccess());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}
