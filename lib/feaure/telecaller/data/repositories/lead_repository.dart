import 'package:http/http.dart';
import 'package:http/http.dart' as authService;
import 'package:lifeinfotech_ams/feaure/telecaller/data/model/lead_models.dart' hide LeadDetailResponse, LeadsListResponse, CreateLeadResponse, TodayLeadsResponse, AddLeadActivityResponse, LeadActivitiesResponse, AddLeadRemarkResponse, LeadRemarksResponse;

import '../../../auth/data/services/auth_service.dart';
import '../model/lead__drop_status_modela.dart';
import '../model/lead_models.dart';
import '../model/montly_leads_model.dart';
import '../model/yeraly_leads_model.dart';

class LeadRepository {
  final AuthService service;

  LeadRepository(this.service);

  /// 1. Get all assigned leads (paginated)
  Future<LeadsListResponse> getLeads(String token, {int page = 1}) async {
    final Map<String, dynamic> response =
        await service.getWithToken("leads?page=$page", token);
    return LeadsListResponse.fromJson(response);
  }

  /// 2. Create a new lead
  Future<CreateLeadResponse> createLead(
      String token, Map<String, String> body) async {
    final Map<String, dynamic> response =
        await service.postWithToken("leads", body, token);
    return CreateLeadResponse.fromJson(response);
  }

  /// 3. Get today's leads
  Future<TodayLeadsResponse> getTodayLeads(String token) async {
    final Map<String, dynamic> response =
        await service.getWithToken("leads/today", token);
    return TodayLeadsResponse.fromJson(response);
  }

  /// 4. Get single lead detail
  Future<LeadDetailResponse> getLeadDetail(String token, int leadId) async {
    final Map<String, dynamic> response =
        await service.getWithToken("leads/$leadId", token);
    return LeadDetailResponse.fromJson(response);
  }

  /// 5. Get Lead Remarks
  Future<LeadRemarksResponse> getLeadRemarks(String token, int leadId) async {
    final Map<String, dynamic> response =
        await service.getWithToken("leads/$leadId/remarks", token);
    return LeadRemarksResponse.fromJson(response);
  }

  /// 6. Add Lead Remark
  Future<AddLeadRemarkResponse> addLeadRemark(
      String token, int leadId, Map<String, dynamic> body) async {
    final Map<String, dynamic> response =
        await service.postWithToken("leads/$leadId/remarks", body, token);
    return AddLeadRemarkResponse.fromJson(response);
  }

  /// 7. Get Lead Activities
  Future<LeadActivitiesResponse> getLeadActivities(String token, int leadId) async {
    final Map<String, dynamic> response =
        await service.getWithToken("leads/$leadId/activities", token);
    return LeadActivitiesResponse.fromJson(response);
  }

  /// 8. Add Lead Activity
  Future<AddLeadActivityResponse> addLeadActivity(
      String token, int leadId, Map<String, dynamic> body) async {
    final Map<String, dynamic> response =
        await service.postWithToken("leads/$leadId/activities", body, token);
    return AddLeadActivityResponse.fromJson(response);
  }


  Future<MonthlyLeadsModel> monthlyLeads(
      String token, {
        int? month,
        int? year,
      }) async {
    try {
      String endpoint = "leads/monthly";

      final queryParams = <String, String>{};

      if (month != null) {
        queryParams['month'] = month.toString();
      }

      if (year != null) {
        queryParams['year'] = year.toString();
      }

      if (queryParams.isNotEmpty) {
        endpoint +=
        '?${queryParams.entries.map((e) => '${e.key}=${e.value}').join('&')}';
      }

      final Map<String, dynamic> response =
      await service.getWithToken(
        endpoint,
        token,
      );

      return MonthlyLeadsModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  Future<YearlyLeadsModel> yearlyLeads(
      String token, {
        int? month,
        int? year,
      }) async {
    try {
      String endpoint = "leads/yearly";

      final queryParams = <String, String>{};

      if (month != null) {
        queryParams['month'] = month.toString();
      }

      if (year != null) {
        queryParams['year'] = year.toString();
      }

      if (queryParams.isNotEmpty) {
        endpoint +=
        '?${queryParams.entries.map((e) => '${e.key}=${e.value}').join('&')}';
      }

      final Map<String, dynamic> response =
      await service.getWithToken(
        endpoint,
        token,
      );

      return YearlyLeadsModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  Future<LeadsListResponse> getLeadsByStatus(
      String token, {
        required String status,
        int page = 1,
      }) async {
    final Map<String, dynamic> response =
    await service.getWithToken(
      "leads?status=${Uri.encodeQueryComponent(status)}&page=$page",
      token,
    );

    return LeadsListResponse.fromJson(response);
  }

  Future<LeadStatusResponse> getLeadStatuses(
      String token,
      ) async {
    final Map<String, dynamic> response =
    await service.getWithToken(
      "leads/statuses",
      token,
    );

    return LeadStatusResponse.fromJson(response);
  }
}
