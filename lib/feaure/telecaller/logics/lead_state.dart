import '../data/model/lead_models.dart';
import '../data/model/montly_leads_model.dart';
import '../data/model/yeraly_leads_model.dart';

abstract class LeadState {}

class LeadInitial extends LeadState {}

class LeadLoading extends LeadState {}

class LeadsListSuccess extends LeadState {
  final LeadsListResponse leadsResponse;
  LeadsListSuccess({required this.leadsResponse});
}

class FollowUpLeadsSuccess extends LeadState {
  final LeadsListResponse response;
  FollowUpLeadsSuccess({required this.response});
}

class ConvertedLeadsSuccess extends LeadState {
  final LeadsListResponse response;
  ConvertedLeadsSuccess({required this.response});
}

class ClosedLeadsSuccess extends LeadState {
  final LeadsListResponse response;
  ClosedLeadsSuccess({required this.response});
}

class CreateLeadSuccess extends LeadState {
  final CreateLeadResponse response;
  CreateLeadSuccess({required this.response});
}

class TodayLeadsSuccess extends LeadState {
  final TodayLeadsResponse response;
  TodayLeadsSuccess({required this.response});
}

class LeadDetailSuccess extends LeadState {
  final LeadDetailResponse response;
  LeadDetailSuccess({required this.response});
}

class LeadRemarksSuccess extends LeadState {
  final LeadRemarksResponse response;
  LeadRemarksSuccess({required this.response});
}

class AddLeadRemarkSuccess extends LeadState {
  final AddLeadRemarkResponse response;
  AddLeadRemarkSuccess({required this.response});
}

class AddLeadActivitySuccess extends LeadState {
  final AddLeadActivityResponse response;
  AddLeadActivitySuccess({required this.response});
}

class LeadActivitiesSuccess extends LeadState {
  final LeadActivitiesResponse response;
  LeadActivitiesSuccess({required this.response});
}

class MonthlyLeadsLoading extends LeadState {}

class MonthlyLeadsSuccess extends LeadState {
  final MonthlyLeadsModel response;
  MonthlyLeadsSuccess({required this.response});
}

class YearlyLeadsLoading extends LeadState {}

class YearlyLeadsSuccess extends LeadState {
  final YearlyLeadsModel response;
  YearlyLeadsSuccess({required this.response});
}

class LeadFailure extends LeadState {
  final String error;
  LeadFailure(this.error);
}




class LeadSuccess extends LeadState {
  final LeadsListResponse response;

  LeadSuccess(this.response);
}

class LeadError extends LeadState {
  final String message;

  LeadError(this.message);
}