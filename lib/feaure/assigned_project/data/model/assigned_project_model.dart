int? _toInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is String) return int.tryParse(value);
  return null;
}

class AssignedProjectModel {
  final int? id;
  final int? customerProjectId;
  final int? userId;
  final String? startDate;
  final String? endDate;
  final int? percentComplete;
  final String? status;
  final String? notes;
  final ProjectDetails? project;
  final Assigner? assigner;

  AssignedProjectModel({
    this.id,
    this.customerProjectId,
    this.userId,
    this.startDate,
    this.endDate,
    this.percentComplete,
    this.status,
    this.notes,
    this.project,
    this.assigner,
  });

  factory AssignedProjectModel.fromJson(Map<String, dynamic> json) {
    return AssignedProjectModel(
      id: _toInt(json['id']),
      customerProjectId: _toInt(json['customer_project_id']),
      userId: _toInt(json['user_id']),
      startDate: json['start_date'],
      endDate: json['end_date'],
      percentComplete: _toInt(json['percent_complete']),
      status: json['status'],
      notes: json['notes'],
      project: json['project'] != null
          ? ProjectDetails.fromJson(json['project'])
          : null,
      assigner: json['assigner'] != null
          ? Assigner.fromJson(json['assigner'])
          : null,
    );
  }
}

class ProjectDetails {
  final int? id;
  final String? name;
  final String? description;
  final Customer? customer;

  ProjectDetails({
    this.id,
    this.name,
    this.description,
    this.customer,
  });

  factory ProjectDetails.fromJson(Map<String, dynamic> json) {
    return ProjectDetails(
      id: _toInt(json['id']),
      name: json['name'],
      description: json['description'],
      customer: json['customer'] != null
          ? Customer.fromJson(json['customer'])
          : null,
    );
  }
}

class Customer {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;

  Customer({this.id, this.name, this.email, this.phone});

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: _toInt(json['id']),
      name: json['name'],
      email: json['email'],
      phone: json['phone']?.toString(),
    );
  }
}

class Assigner {
  final int? id;
  final String? name;
  final String? email;

  Assigner({this.id, this.name, this.email});

  factory Assigner.fromJson(Map<String, dynamic> json) {
    return Assigner(
      id: _toInt(json['id']),
      name: json['name'],
      email: json['email'],
    );
  }
}

class AssignedProjectListResponse {
  final bool success;
  final String message;
  final List<AssignedProjectModel> data;

  AssignedProjectListResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory AssignedProjectListResponse.fromJson(Map<String, dynamic> json) {
    List<AssignedProjectModel> list = [];
    if (json['data'] != null && json['data']['data'] != null) {
      list = (json['data']['data'] as List)
          .map((e) => AssignedProjectModel.fromJson(e))
          .toList();
    }
    return AssignedProjectListResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: list,
    );
  }
}

class ProjectActivityModel {
  final int? id;
  final String? activityType;
  final String? description;

  ProjectActivityModel({this.id, this.activityType, this.description});

  factory ProjectActivityModel.fromJson(Map<String, dynamic> json) {
    return ProjectActivityModel(
      id: _toInt(json['id']),
      activityType: json['activity_type'],
      description: json['description'],
    );
  }
}

class ProjectDetailData {
  final AssignedProjectModel? assignment;
  final List<ProjectActivityModel> recentActivities;

  ProjectDetailData({this.assignment, required this.recentActivities});

  factory ProjectDetailData.fromJson(Map<String, dynamic> json) {
    return ProjectDetailData(
      assignment: json['assignment'] != null
          ? AssignedProjectModel.fromJson(json['assignment'])
          : null,
      recentActivities: (json['recent_activities'] as List?)
              ?.map((e) => ProjectActivityModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class ProjectDetailResponse {
  final bool success;
  final ProjectDetailData? data;

  ProjectDetailResponse({required this.success, this.data});

  factory ProjectDetailResponse.fromJson(Map<String, dynamic> json) {
    return ProjectDetailResponse(
      success: json['success'] ?? false,
      data: json['data'] != null ? ProjectDetailData.fromJson(json['data']) : null,
    );
  }
}

class ProjectActivityResponse {
  final bool success;
  final String message;
  final List<ProjectActivityModel> data;

  ProjectActivityResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ProjectActivityResponse.fromJson(Map<String, dynamic> json) {
    List<ProjectActivityModel> list = [];
    if (json['data'] != null && json['data']['data'] != null) {
      list = (json['data']['data'] as List)
          .map((e) => ProjectActivityModel.fromJson(e))
          .toList();
    }
    return ProjectActivityResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: list,
    );
  }
}
