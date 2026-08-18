abstract class AttendanceEvent {}

class GetTodayStatusEvent extends AttendanceEvent {}

class CheckInEvent extends AttendanceEvent {}

class CheckOutEvent extends AttendanceEvent {}

class GetHistoryEvent extends AttendanceEvent {
  final int month;
  final int year;

  GetHistoryEvent({required this.month, required this.year});
}
