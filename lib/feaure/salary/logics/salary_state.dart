import '../data/model/salary_models.dart';

abstract class SalaryState {}

class SalaryInitial extends SalaryState {}

class SalaryLoading extends SalaryState {}

class SalaryHistorySuccess extends SalaryState {
  final SalaryHistoryResponse historyResponse;
  SalaryHistorySuccess({required this.historyResponse});
}

class MonthlySalarySuccess extends SalaryState {
  final MonthlySalaryResponse monthlySalary;
  MonthlySalarySuccess({required this.monthlySalary});
}

class SalaryByIdSuccess extends SalaryState {
  final MonthlySalaryResponse salaryDetail;
  SalaryByIdSuccess({required this.salaryDetail});
}

class AcceptSalarySuccess extends SalaryState {
  final MonthlySalaryResponse acceptedSalary;
  AcceptSalarySuccess({required this.acceptedSalary});
}

class SalaryFailure extends SalaryState {
  final String error;
  SalaryFailure(this.error);
}
