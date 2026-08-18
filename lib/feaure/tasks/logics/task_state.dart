import '../data/model/task_model.dart';

abstract class TaskState {}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskLoaded extends TaskState {
  final TodayTasksResponse tasksResponse;
  TaskLoaded(this.tasksResponse);
}

class TaskSubmitSuccess extends TaskState {
  final TaskSubmitResponse submitResponse;
  TaskSubmitSuccess(this.submitResponse);
}

class TaskFailure extends TaskState {
  final String error;
  TaskFailure(this.error);
}
