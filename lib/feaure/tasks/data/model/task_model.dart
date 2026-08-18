class ProjectModel {
  final int? id;
  final String? name;
  final String? type;

  ProjectModel({this.id, this.name, this.type});

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'],
      name: json['name'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
    };
  }
}

class TaskModel {
  final int? id;
  final String? userId;
  final String? customerProjectId;
  final String? taskDate;
  final String? status;
  final String? taskNote;
  final String? completedAt;
  final String? createdAt;
  final String? updatedAt;
  final ProjectModel? project;

  TaskModel({
    this.id,
    this.userId,
    this.customerProjectId,
    this.taskDate,
    this.status,
    this.taskNote,
    this.completedAt,
    this.createdAt,
    this.updatedAt,
    this.project,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      userId: json['user_id']?.toString(), // Handle both int and string
      customerProjectId: json['customer_project_id']?.toString(), // Handle both int and string
      taskDate: json['task_date'],
      status: json['status'],
      taskNote: json['task_note'],
      completedAt: json['completed_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      project: json['project'] != null ? ProjectModel.fromJson(json['project']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'customer_project_id': customerProjectId,
      'task_date': taskDate,
      'status': status,
      'task_note': taskNote,
      'completed_at': completedAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'project': project?.toJson(),
    };
  }
}

class TodayTasksResponse {
  final bool success;
  final String message;
  final TodayTasksData? data;

  TodayTasksResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory TodayTasksResponse.fromJson(Map<String, dynamic> json) {
    return TodayTasksResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? TodayTasksData.fromJson(json['data']) : null,
    );
  }
}

class TodayTasksData {
  final String? date;
  final int? totalTasks;
  final List<TaskModel> tasks;

  TodayTasksData({
    this.date,
    this.totalTasks,
    required this.tasks,
  });

  factory TodayTasksData.fromJson(Map<String, dynamic> json) {
    return TodayTasksData(
      date: json['date'],
      totalTasks: json['total_tasks'] is int ? json['total_tasks'] : int.tryParse(json['total_tasks']?.toString() ?? '0'),
      tasks: (json['tasks'] as List?)
              ?.map((e) => TaskModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class TaskSubmitResponse {
  final bool success;
  final String message;
  final List<TaskModel> data;

  TaskSubmitResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory TaskSubmitResponse.fromJson(Map<String, dynamic> json) {
    return TaskSubmitResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: (json['data'] as List?)
              ?.map((e) => TaskModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
