import '../../../auth/data/services/auth_service.dart';
import '../model/task_model.dart';

class TaskRepository {
  final AuthService service;

  TaskRepository(this.service);

  /// GET /api/tasks/today
  Future<TodayTasksResponse> getTodayTasks(String token) async {
    final Map<String, dynamic> response =
        await service.getWithToken("tasks/today", token);
    return TodayTasksResponse.fromJson(response);
  }

  /// POST /api/tasks/submit
  /// Note: The user mentioned GET but provided a body. 
  /// Following patterns where bodies are sent, we use POST.
  Future<TaskSubmitResponse> submitTask(String token, Map<String, dynamic> body) async {
    final Map<String, dynamic> response =
        await service.postWithToken("tasks/submit", body, token);
    return TaskSubmitResponse.fromJson(response);
  }
}
