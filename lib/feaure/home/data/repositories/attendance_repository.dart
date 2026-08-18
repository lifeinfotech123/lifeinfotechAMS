import '../../../auth/data/services/auth_service.dart';
import '../models/attendance_models.dart';

class AttendanceRepository {
  final AuthService service;

  AttendanceRepository(this.service);

  Future<TodayStatusResponse> getTodayStatus(String token) async {
    final Map<String, dynamic> response =
        await service.getWithToken("attendance/today", token);
    return TodayStatusResponse.fromJson(response);
  }

  Future<CheckInOutResponse> checkIn(String token) async {
    final Map<String, dynamic> response =
        await service.postWithToken("attendance/check-in", {}, token);
    return CheckInOutResponse.fromJson(response);
  }

  Future<CheckInOutResponse> checkOut(String token) async {
    final Map<String, dynamic> response =
        await service.postWithToken("attendance/check-out", {}, token);
    return CheckInOutResponse.fromJson(response);
  }

  Future<AttendanceHistoryResponse> getHistory(String token, int month, int year) async {
    final Map<String, dynamic> response =
        await service.getWithToken("attendance/history?month=$month&year=$year", token);
    return AttendanceHistoryResponse.fromJson(response);
  }
}
