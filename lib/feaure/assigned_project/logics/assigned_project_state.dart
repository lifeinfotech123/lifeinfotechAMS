import '../data/model/assigned_project_model.dart';

abstract class AssignedProjectState {}

class AssignedProjectInitial extends AssignedProjectState {}

class AssignedProjectLoading extends AssignedProjectState {}

class AssignedProjectListLoaded extends AssignedProjectState {
  final List<AssignedProjectModel> projects;

  AssignedProjectListLoaded(this.projects);
}

class AssignedProjectDetailLoaded extends AssignedProjectState {
  final ProjectDetailData projectDetail;
  final List<ProjectActivityModel> activities;
  final List<String> statusOptions;

  AssignedProjectDetailLoaded(this.projectDetail, this.activities, this.statusOptions);
}

class AssignedProjectStatusUpdated extends AssignedProjectState {
  final String message;

  AssignedProjectStatusUpdated(this.message);
}

class AssignedProjectError extends AssignedProjectState {
  final String error;

  AssignedProjectError(this.error);
}
