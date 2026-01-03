import 'package:bloc/bloc.dart';
import '../data/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<UserLoginEvent>(_onUserLogin);
    on<AdminLoginEvent>(_onAdminLogin);
  }

  Future<void> _onUserLogin(UserLoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result = await repository.loginUser(event.email, event.password);

      // save to shared prefs
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_id', result.userId);
      await prefs.setString('user_validity', result.validity);

      emit(AuthUserSuccess(userId: result.userId, validity: result.validity));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onAdminLogin(AdminLoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result = await repository.loginAdmin(event.email, event.password);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('admin_id', result.adminId);

      emit(AuthAdminSuccess(adminId: result.adminId));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}
