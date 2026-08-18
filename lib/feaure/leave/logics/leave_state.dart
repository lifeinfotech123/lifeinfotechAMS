import '../data/model/leave_models.dart';

abstract class LeaveState {}

class LeaveInitial extends LeaveState {}

class LeaveLoading extends LeaveState {}

class LeaveHistorySuccess extends LeaveState {
  final LeaveHistoryResponse historyResponse;
  LeaveHistorySuccess({required this.historyResponse});
}

class ApplyLeaveSuccess extends LeaveState {
  final ApplyLeaveResponse applyResponse;
  ApplyLeaveSuccess({required this.applyResponse});
}

class LeaveFailure extends LeaveState {
  final String error;
  LeaveFailure(this.error);
}
