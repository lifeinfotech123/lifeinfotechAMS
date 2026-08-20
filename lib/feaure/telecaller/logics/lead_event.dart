abstract class LeadEvent {}

// =========================================================
// GET ALL LEADS
// =========================================================

class GetLeadsEvent extends LeadEvent {
  final int page;

  GetLeadsEvent({
    this.page = 1,
  });
}

// =========================================================
// CREATE LEAD
// =========================================================

class CreateLeadEvent extends LeadEvent {
  final Map<String, String> body;

  CreateLeadEvent({
    required this.body,
  });
}

// =========================================================
// TODAY LEADS
// =========================================================

class GetTodayLeadsEvent extends LeadEvent {}

// =========================================================
// LEAD DETAIL
// =========================================================

class GetLeadDetailEvent extends LeadEvent {
  final int leadId;

  GetLeadDetailEvent({
    required this.leadId,
  });
}

// =========================================================
// GET LEAD REMARKS
// =========================================================

class GetLeadRemarksEvent extends LeadEvent {
  final int leadId;

  GetLeadRemarksEvent({
    required this.leadId,
  });
}

// =========================================================
// ADD LEAD REMARK
// =========================================================

class AddLeadRemarkEvent extends LeadEvent {
  final int leadId;
  final Map<String, dynamic> body;

  AddLeadRemarkEvent({
    required this.leadId,
    required this.body,
  });
}

// =========================================================
// GET LEAD ACTIVITIES
// =========================================================

class GetLeadActivitiesEvent extends LeadEvent {
  final int leadId;

  GetLeadActivitiesEvent({
    required this.leadId,
  });
}

// =========================================================
// ADD LEAD ACTIVITY
// =========================================================

class AddLeadActivityEvent extends LeadEvent {
  final int leadId;
  final Map<String, dynamic> body;

  AddLeadActivityEvent({
    required this.leadId,
    required this.body,
  });
}

// =========================================================
// GET MONTHLY LEADS
// =========================================================

class GetMonthlyLeadsEvent extends LeadEvent {
  GetMonthlyLeadsEvent();
}
class GetYearlyLeadsEvent extends LeadEvent {
  GetYearlyLeadsEvent();
}




class GetLeadsByStatusEvent extends LeadEvent {
  final String status;
  final int page;

  GetLeadsByStatusEvent({
    required this.status,
    this.page = 1,
  });
}