abstract class AssignedProjectEvent {}

class FetchAssignedProjects extends AssignedProjectEvent {
  final String? status;
  final String? type;

  FetchAssignedProjects({this.status, this.type});
}

class FetchProjectDetails extends AssignedProjectEvent {
  final int projectId;

  FetchProjectDetails(this.projectId);
}

class UpdateProjectStatus extends AssignedProjectEvent {
  final int projectId;
  final String newStatus;

  UpdateProjectStatus(this.projectId, this.newStatus);
}
