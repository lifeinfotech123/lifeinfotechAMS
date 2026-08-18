import '../../../auth/data/services/auth_service.dart';
import '../model/salary_models.dart';

class SalaryRepository {
  final AuthService service;

  SalaryRepository(this.service);

  /// GET /api/salary/history
  Future<SalaryHistoryResponse> getSalaryHistory(String token) async {
    final Map<String, dynamic> response =
        await service.getWithToken("salary/history", token);
    print("Salary History Response: $response");
    return SalaryHistoryResponse.fromJson(response);
  }

  /// GET /api/salary/month/{month}?year={year}
  Future<MonthlySalaryResponse> getMonthlySalary(
      String token, int month, int year) async {
    final Map<String, dynamic> response =
        await service.getWithToken("salary/month/$month?year=$year", token);
    print("Monthly Salary Response: $response");
    return MonthlySalaryResponse.fromJson(response);
  }

  /// GET /api/salary/{id}
  Future<MonthlySalaryResponse> getSalaryById(String token, int id) async {
    final Map<String, dynamic> response =
        await service.getWithToken("salary/$id", token);
    print("Salary Detail Response: $response");
    return MonthlySalaryResponse.fromJson(response);
  }

  /// PUT /api/salary/{id}/accept
  Future<MonthlySalaryResponse> acceptSalary(String token, int id) async {
    final Map<String, dynamic> response =
        await service.putWithToken("salary/$id/accept", {"status": "accepted"}, token);
    print("Accept Salary Response: $response");
    return MonthlySalaryResponse.fromJson(response);
  }
}
