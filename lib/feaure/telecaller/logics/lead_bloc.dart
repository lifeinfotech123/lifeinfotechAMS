import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/repositories/lead_repository.dart';
import 'lead_event.dart';
import 'lead_state.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/repositories/lead_repository.dart';
import 'lead_event.dart';
import 'lead_state.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';


import 'lead_event.dart';
import 'lead_state.dart';

class LeadBloc extends Bloc<LeadEvent, LeadState> {
  final LeadRepository repository;

  LeadBloc(this.repository) : super(LeadInitial()) {

    // =======================================================
    // EVENTS
    // =======================================================

    // ALL LEADS
    on<GetLeadsEvent>(_onGetLeads);

    // CREATE LEAD
    on<CreateLeadEvent>(_onCreateLead);

    // TODAY LEADS
    on<GetTodayLeadsEvent>(_onGetTodayLeads);

    // STATUS WISE LEADS
    on<GetLeadsByStatusEvent>(_onGetLeadsByStatus);

    // LEAD DETAIL
    on<GetLeadDetailEvent>(_onGetLeadDetail);

    // LEAD REMARKS
    on<GetLeadRemarksEvent>(_onGetLeadRemarks);

    // ADD LEAD REMARK
    on<AddLeadRemarkEvent>(_onAddLeadRemark);

    // LEAD ACTIVITIES
    on<GetLeadActivitiesEvent>(_onGetLeadActivities);

    // ADD LEAD ACTIVITY
    on<AddLeadActivityEvent>(_onAddLeadActivity);

    // MONTHLY
    on<GetMonthlyLeadsEvent>(_onGetMonthlyLeads);

    // YEARLY
    on<GetYearlyLeadsEvent>(_onGetYearlyLeads);
  }

  // =========================================================
  // GET TOKEN
  // =========================================================

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('access_token');

    debugPrint(
      "TOKEN EXISTS: ${token != null && token.isNotEmpty}",
    );

    return token;
  }

  // =========================================================
  // GET ALL LEADS
  // =========================================================

  Future<void> _onGetLeads(
      GetLeadsEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(LeadLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.getLeads(
        token,
        page: event.page,
      );

      emit(
        LeadsListSuccess(
          leadsResponse: result,
        ),
      );
    } catch (e) {
      debugPrint("GET LEADS ERROR: $e");

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // GET LEADS BY STATUS
  // FOLLOW UP / CLOSED / FINAL PROJECT
  // =========================================================

  Future<void> _onGetLeadsByStatus(
      GetLeadsByStatusEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(LeadLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      debugPrint(
        "GET LEADS BY STATUS: ${event.status}",
      );

      final result = await repository.getLeadsByStatus(
        token,
        status: event.status,
        page: event.page,
      );

      if (event.status.toLowerCase() == 'follow up') {
        emit(FollowUpLeadsSuccess(response: result));
      } else if (event.status.toLowerCase() == 'converted') {
        emit(ConvertedLeadsSuccess(response: result));
      } else if (event.status.toLowerCase() == 'closed') {
        emit(ClosedLeadsSuccess(response: result));
      } else {
        emit(
          LeadsListSuccess(
            leadsResponse: result,
          ),
        );
      }
    } catch (e) {
      debugPrint(
        "GET LEADS BY STATUS ERROR: $e",
      );

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // CREATE LEAD
  // =========================================================

  Future<void> _onCreateLead(
      CreateLeadEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(LeadLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.createLead(
        token,
        event.body,
      );

      emit(
        CreateLeadSuccess(
          response: result,
        ),
      );
    } catch (e) {
      debugPrint("CREATE LEAD ERROR: $e");

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // TODAY LEADS
  // =========================================================

  Future<void> _onGetTodayLeads(
      GetTodayLeadsEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(LeadLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.getTodayLeads(
        token,
      );

      emit(
        TodayLeadsSuccess(
          response: result,
        ),
      );
    } catch (e) {
      debugPrint("TODAY LEADS ERROR: $e");

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // LEAD DETAIL
  // =========================================================

  Future<void> _onGetLeadDetail(
      GetLeadDetailEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(LeadLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.getLeadDetail(
        token,
        event.leadId,
      );

      emit(
        LeadDetailSuccess(
          response: result,
        ),
      );
    } catch (e) {
      debugPrint("LEAD DETAIL ERROR: $e");

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // GET LEAD REMARKS
  // =========================================================

  Future<void> _onGetLeadRemarks(
      GetLeadRemarksEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(LeadLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.getLeadRemarks(
        token,
        event.leadId,
      );

      emit(
        LeadRemarksSuccess(
          response: result,
        ),
      );
    } catch (e) {
      debugPrint("LEAD REMARKS ERROR: $e");

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // ADD LEAD REMARK
  // =========================================================

  Future<void> _onAddLeadRemark(
      AddLeadRemarkEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(LeadLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.addLeadRemark(
        token,
        event.leadId,
        event.body,
      );

      emit(
        AddLeadRemarkSuccess(
          response: result,
        ),
      );
    } catch (e) {
      debugPrint("ADD REMARK ERROR: $e");

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // GET LEAD ACTIVITIES
  // =========================================================

  Future<void> _onGetLeadActivities(
      GetLeadActivitiesEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(LeadLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.getLeadActivities(
        token,
        event.leadId,
      );

      emit(
        LeadActivitiesSuccess(
          response: result,
        ),
      );
    } catch (e) {
      debugPrint("LEAD ACTIVITIES ERROR: $e");

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // ADD LEAD ACTIVITY
  // =========================================================

  Future<void> _onAddLeadActivity(
      AddLeadActivityEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(LeadLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.addLeadActivity(
        token,
        event.leadId,
        event.body,
      );

      emit(
        AddLeadActivitySuccess(
          response: result,
        ),
      );
    } catch (e) {
      debugPrint("ADD ACTIVITY ERROR: $e");

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // MONTHLY LEADS
  // =========================================================

  Future<void> _onGetMonthlyLeads(
      GetMonthlyLeadsEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(MonthlyLeadsLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.monthlyLeads(
        token,
      );

      emit(
        MonthlyLeadsSuccess(
          response: result,
        ),
      );
    } catch (e) {
      debugPrint("MONTHLY LEADS ERROR: $e");

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // YEARLY LEADS
  // =========================================================

  Future<void> _onGetYearlyLeads(
      GetYearlyLeadsEvent event,
      Emitter<LeadState> emit,
      ) async {
    emit(YearlyLeadsLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          LeadFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.yearlyLeads(
        token,
      );

      emit(
        YearlyLeadsSuccess(
          response: result,
        ),
      );
    } catch (e) {
      debugPrint("YEARLY LEADS ERROR: $e");

      emit(
        LeadFailure(
          e.toString(),
        ),
      );
    }
  }
}