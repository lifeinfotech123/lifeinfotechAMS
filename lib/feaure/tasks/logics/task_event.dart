abstract class TaskEvent {}

class FetchTodayTasks extends TaskEvent {}

class SubmitTaskEvent extends TaskEvent {
  final int customerProjectId;
  final String taskNote;
  final String taskDate;
  final String status;

  SubmitTaskEvent({
    required this.customerProjectId,
    required this.taskNote,
    required this.taskDate,
    required this.status,
  });
}
