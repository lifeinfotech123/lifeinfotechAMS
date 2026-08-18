import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/repositories/salary_repository.dart';
import 'salary_event.dart';
import 'salary_state.dart';

class SalaryBloc extends Bloc<SalaryEvent, SalaryState> {
  final SalaryRepository repository;

  SalaryBloc(this.repository) : super(SalaryInitial()) {
    on<GetSalaryHistoryEvent>(_onGetSalaryHistory);
    on<GetMonthlySalaryEvent>(_onGetMonthlySalary);
    on<GetSalaryByIdEvent>(_onGetSalaryById);
    on<AcceptSalaryEvent>(_onAcceptSalary);
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<void> _onGetSalaryHistory(
      GetSalaryHistoryEvent event, Emitter<SalaryState> emit) async {
    emit(SalaryLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(SalaryFailure('No token found. Please login again.'));
        return;
      }
      final result = await repository.getSalaryHistory(token);
      emit(SalaryHistorySuccess(historyResponse: result));
    } catch (e) {
      emit(SalaryFailure(e.toString()));
    }
  }

  Future<void> _onGetMonthlySalary(
      GetMonthlySalaryEvent event, Emitter<SalaryState> emit) async {
    emit(SalaryLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(SalaryFailure('No token found. Please login again.'));
        return;
      }
      final result =
          await repository.getMonthlySalary(token, event.month, event.year);
      emit(MonthlySalarySuccess(monthlySalary: result));
    } catch (e) {
      emit(SalaryFailure(e.toString()));
    }
  }

  Future<void> _onGetSalaryById(
      GetSalaryByIdEvent event, Emitter<SalaryState> emit) async {
    emit(SalaryLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(SalaryFailure('No token found. Please login again.'));
        return;
      }
      final result = await repository.getSalaryById(token, event.id);
      emit(SalaryByIdSuccess(salaryDetail: result));
    } catch (e) {
      emit(SalaryFailure(e.toString()));
    }
  }

  Future<void> _onAcceptSalary(
      AcceptSalaryEvent event, Emitter<SalaryState> emit) async {
    emit(SalaryLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(SalaryFailure('No token found. Please login again.'));
        return;
      }
      final result = await repository.acceptSalary(token, event.id);
      emit(AcceptSalarySuccess(acceptedSalary: result));
    } catch (e) {
      emit(SalaryFailure(e.toString()));
    }
  }
}
