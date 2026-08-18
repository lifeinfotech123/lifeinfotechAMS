import '../../../auth/data/services/auth_service.dart';
import '../model/leave_models.dart';

class LeaveRepository {
  final AuthService service;

  LeaveRepository(this.service);

  /// POST /api/leave/apply
  Future<ApplyLeaveResponse> applyLeave({
    required String token,
    required String subject,
    required String startDate,
    required String endDate,
    required String remark,
  }) async {
    final Map<String, dynamic> response = await service.postWithToken(
      "leave/apply",
      {
        "subject": subject,
        "start_date": startDate,
        "end_date": endDate,
        "remark": remark,
      },
      token,
    );
    return ApplyLeaveResponse.fromJson(response);
  }

  /// GET /api/leave/history
  /// URL can accept optional year and status params
  Future<LeaveHistoryResponse> getLeaveHistory({
    required String token,
    String? status,
    int? year,
    int page = 1,
  }) async {
    String endpoint = "leave/history?page=$page";
    if (status != null && status.isNotEmpty) {
      endpoint += "&status=$status";
    }
    if (year != null) {
      endpoint += "&year=$year";
    }

    final Map<String, dynamic> response =
        await service.getWithToken(endpoint, token);
    return LeaveHistoryResponse.fromJson(response);
  }
}
