import '../data/models/attendance_models.dart';

abstract class AttendanceState {}

class AttendanceInitial extends AttendanceState {}

class AttendanceLoading extends AttendanceState {}

class TodayStatusSuccess extends AttendanceState {
  final TodayStatusResponse todayStatus;
  TodayStatusSuccess({required this.todayStatus});
}

class CheckInSuccess extends AttendanceState {
  final CheckInOutResponse response;
  CheckInSuccess({required this.response});
}

class CheckOutSuccess extends AttendanceState {
  final CheckInOutResponse response;
  CheckOutSuccess({required this.response});
}

class HistorySuccess extends AttendanceState {
  final AttendanceHistoryResponse historyResponse;
  HistorySuccess({required this.historyResponse});
}

class AttendanceFailure extends AttendanceState {
  final String error;
  AttendanceFailure(this.error);
}
