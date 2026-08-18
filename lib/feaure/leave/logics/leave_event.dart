abstract class LeaveEvent {}

class GetLeaveHistoryEvent extends LeaveEvent {
  final String? status;
  final int? year;
  GetLeaveHistoryEvent({this.status, this.year});
}

class ApplyLeaveEvent extends LeaveEvent {
  final String subject;
  final String startDate;
  final String endDate;
  final String remark;

  ApplyLeaveEvent({
    required this.subject,
    required this.startDate,
    required this.endDate,
    required this.remark,
  });
}
