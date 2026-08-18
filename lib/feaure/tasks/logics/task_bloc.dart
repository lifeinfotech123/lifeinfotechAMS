import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/repositories/task_repository.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repository;

  TaskBloc(this.repository) : super(TaskInitial()) {
    on<FetchTodayTasks>(_onFetchTodayTasks);
    on<SubmitTaskEvent>(_onSubmitTask);
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<void> _onFetchTodayTasks(FetchTodayTasks event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    try {
      final token = await _getToken();
      if (token == null) {
        emit(TaskFailure("No token found"));
        return;
      }
      final response = await repository.getTodayTasks(token);
      emit(TaskLoaded(response));
    } catch (e) {
      emit(TaskFailure(e.toString()));
    }
  }

  Future<void> _onSubmitTask(SubmitTaskEvent event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    try {
      final token = await _getToken();
      if (token == null) {
        emit(TaskFailure("No token found"));
        return;
      }
      final body = {
        "customer_project_id": event.customerProjectId,
        "task_note": event.taskNote,
        "task_date": event.taskDate,
        "status": event.status,
      };
      final response = await repository.submitTask(token, body);
      emit(TaskSubmitSuccess(response));
      add(FetchTodayTasks()); // Refresh today tasks after submission
    } catch (e) {
      emit(TaskFailure(e.toString()));
    }
  }
}
