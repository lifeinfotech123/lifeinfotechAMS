import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/repositories/attendance_repository.dart';
import 'attendance_event.dart';
import 'attendance_state.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final AttendanceRepository repository;

  AttendanceBloc(this.repository) : super(AttendanceInitial()) {
    on<GetTodayStatusEvent>(_onGetTodayStatus);
    on<CheckInEvent>(_onCheckIn);
    on<CheckOutEvent>(_onCheckOut);
    on<GetHistoryEvent>(_onGetHistory);
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<void> _onGetTodayStatus(
      GetTodayStatusEvent event, Emitter<AttendanceState> emit) async {
    emit(AttendanceLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(AttendanceFailure('No token found. Please login again.'));
        return;
      }
      final result = await repository.getTodayStatus(token);
      emit(TodayStatusSuccess(todayStatus: result));
    } catch (e) {
      emit(AttendanceFailure(e.toString()));
    }
  }

  Future<void> _onCheckIn(
      CheckInEvent event, Emitter<AttendanceState> emit) async {
    emit(AttendanceLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(AttendanceFailure('No token found. Please login again.'));
        return;
      }
      final result = await repository.checkIn(token);
      emit(CheckInSuccess(response: result));
    } catch (e) {
      emit(AttendanceFailure(e.toString()));
    }
  }

  Future<void> _onCheckOut(
      CheckOutEvent event, Emitter<AttendanceState> emit) async {
    emit(AttendanceLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(AttendanceFailure('No token found. Please login again.'));
        return;
      }
      final result = await repository.checkOut(token);
      emit(CheckOutSuccess(response: result));
    } catch (e) {
      emit(AttendanceFailure(e.toString()));
    }
  }

  Future<void> _onGetHistory(
      GetHistoryEvent event, Emitter<AttendanceState> emit) async {
    emit(AttendanceLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(AttendanceFailure('No token found. Please login again.'));
        return;
      }
      final result = await repository.getHistory(token, event.month, event.year);
      emit(HistorySuccess(historyResponse: result));
    } catch (e) {
      emit(AttendanceFailure(e.toString()));
    }
  }
}
