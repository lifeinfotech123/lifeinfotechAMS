import '../data/model/lead__drop_status_modela.dart';

abstract class LeadStatusState {}

class LeadStatusInitial extends LeadStatusState {}

class LeadStatusLoading extends LeadStatusState {}

class LeadStatusSuccess extends LeadStatusState {
  final LeadStatusResponse response;

  LeadStatusSuccess(this.response);
}

class LeadStatusFailure extends LeadStatusState {
  final String error;

  LeadStatusFailure(this.error);
}///  Amrita Kumari

