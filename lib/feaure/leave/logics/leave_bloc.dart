import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/repositories/leave_repository.dart';
import 'leave_event.dart';
import 'leave_state.dart';

class LeaveBloc extends Bloc<LeaveEvent, LeaveState> {
  final LeaveRepository repository;

  LeaveBloc(this.repository) : super(LeaveInitial()) {
    on<GetLeaveHistoryEvent>(_onGetLeaveHistory);
    on<ApplyLeaveEvent>(_onApplyLeave);
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<void> _onGetLeaveHistory(
      GetLeaveHistoryEvent event, Emitter<LeaveState> emit) async {
    emit(LeaveLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(LeaveFailure('No token found. Please login again.'));
        return;
      }
      final result = await repository.getLeaveHistory(
        token: token,
        status: event.status,
        year: event.year,
      );
      emit(LeaveHistorySuccess(historyResponse: result));
    } catch (e) {
      emit(LeaveFailure(e.toString()));
    }
  }

  Future<void> _onApplyLeave(
      ApplyLeaveEvent event, Emitter<LeaveState> emit) async {
    emit(LeaveLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(LeaveFailure('No token found. Please login again.'));
        return;
      }
      final result = await repository.applyLeave(
        token: token,
        subject: event.subject,
        startDate: event.startDate,
        endDate: event.endDate,
        remark: event.remark,
      );
      emit(ApplyLeaveSuccess(applyResponse: result));
      // Re-fetch history? The caller will decide or we can just emit success.
    } catch (e) {
      emit(LeaveFailure(e.toString()));
    }
  }
}
