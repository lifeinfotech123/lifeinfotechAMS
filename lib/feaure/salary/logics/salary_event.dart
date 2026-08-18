abstract class SalaryEvent {}

class GetSalaryHistoryEvent extends SalaryEvent {}

class GetMonthlySalaryEvent extends SalaryEvent {
  final int month;
  final int year;
  GetMonthlySalaryEvent({required this.month, required this.year});
}

class GetSalaryByIdEvent extends SalaryEvent {
  final int id;
  GetSalaryByIdEvent({required this.id});
}

class AcceptSalaryEvent extends SalaryEvent {
  final int id;
  AcceptSalaryEvent({required this.id});
}
