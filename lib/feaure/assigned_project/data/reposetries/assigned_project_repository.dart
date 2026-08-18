import '../../../auth/data/services/auth_service.dart';
import '../model/assigned_project_model.dart';

class AssignedProjectRepository {
  final AuthService service;

  AssignedProjectRepository(this.service);

  Future<AssignedProjectListResponse> getAssignedProjects(String token, {String? status, String? type}) async {
    String endpoint = 'projects/assigned';
    
    // Construct query parameters
    List<String> queryParams = [];
    if (status != null && status.isNotEmpty && status != 'All') {
      queryParams.add('status=$status');
    }
    if (type != null && type.isNotEmpty && type != 'All') {
      queryParams.add('type=$type');
    }
    
    if (queryParams.isNotEmpty) {
      endpoint += '?${queryParams.join('&')}';
    }

    final response = await service.getWithToken(endpoint, token);
    return AssignedProjectListResponse.fromJson(response);
  }

  Future<ProjectDetailResponse> getProjectDetails(String token, int id) async {
    final response = await service.getWithToken('projects/assigned/$id', token);
    return ProjectDetailResponse.fromJson(response);
  }

  Future<ProjectActivityResponse> getProjectActivities(String token, int id) async {
    final response = await service.getWithToken('projects/assigned/$id/activities', token);
    return ProjectActivityResponse.fromJson(response);
  }

  Future<List<String>> getStatusOptions(String token) async {
    try {
      final response = await service.getWithToken('projects/status-options', token);
      if (response['success'] == true && response['data'] != null) {
        if (response['data'] is Map) {
          // If the backend returns an associative array/map {"in-progress": "In Progress"}
          // Usually values are the display labels, or keys are. We'll use values if it's string.
          return (response['data'] as Map).values.map((e) => e.toString()).toList();
        } else if (response['data'] is List) {
          return (response['data'] as List).map((e) {
            if (e is Map) {
              return (e['name'] ?? e['status'] ?? e['value'] ?? e.toString()).toString();
            }
            return e.toString();
          }).toList();
        }
      }
    } catch(e) {
      print("Error fetching status options: $e");
    }
    // Return robust fallbacks if API structure differs or fails
    return ['planning', 'in-progress', 'on hold', 'completed'];
  }

  /// Mock Update Project Status
  Future<bool> updateProjectStatus(String token, int id, String status) async {
    // This is a placeholder since the exact URL and body were not provided.
    // Try sending a POST/PUT request.
    try {
      final response = await service.postWithToken('projects/assigned/$id/status', {'status': status}, token);
      return response['success'] == true;
    } catch (e) {
      // Return false if the assumed endpoint fails.
      return false;
    }
  }
}
