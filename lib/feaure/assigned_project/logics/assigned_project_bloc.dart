import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/reposetries/assigned_project_repository.dart';
import 'assigned_project_event.dart';
import 'assigned_project_state.dart';

class AssignedProjectBloc extends Bloc<AssignedProjectEvent, AssignedProjectState> {
  final AssignedProjectRepository repository;

  AssignedProjectBloc(this.repository) : super(AssignedProjectInitial()) {
    on<FetchAssignedProjects>(_onFetchAssignedProjects);
    on<FetchProjectDetails>(_onFetchProjectDetails);
    on<UpdateProjectStatus>(_onUpdateProjectStatus);
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<void> _onFetchAssignedProjects(
      FetchAssignedProjects event, Emitter<AssignedProjectState> emit) async {
    emit(AssignedProjectLoading());
    try {
      final token = await _getToken();
      if (token == null) {
        emit(AssignedProjectError("Unauthenticated"));
        return;
      }
      final response = await repository.getAssignedProjects(token, status: event.status, type: event.type);
      emit(AssignedProjectListLoaded(response.data));
    } catch (e) {
      emit(AssignedProjectError(e.toString()));
    }
  }

  Future<void> _onFetchProjectDetails(
      FetchProjectDetails event, Emitter<AssignedProjectState> emit) async {
    emit(AssignedProjectLoading());
    try {
      final token = await _getToken();
      if (token == null) {
        emit(AssignedProjectError("Unauthenticated"));
        return;
      }

      // Parallelly fetch details, activities, and options
      final detailFuture = repository.getProjectDetails(token, event.projectId);
      final activitiesFuture = repository.getProjectActivities(token, event.projectId);
      final statusFuture = repository.getStatusOptions(token);

      final detailResponse = await detailFuture;
      final activitiesResponse = await activitiesFuture;
      final statusResponse = await statusFuture;

      if (detailResponse.data != null) {
        emit(AssignedProjectDetailLoaded(
          detailResponse.data!,
          activitiesResponse.data,
          statusResponse,
        ));
      } else {
        emit(AssignedProjectError("Failed to fetch project details"));
      }
    } catch (e) {
      emit(AssignedProjectError(e.toString()));
    }
  }

  Future<void> _onUpdateProjectStatus(
      UpdateProjectStatus event, Emitter<AssignedProjectState> emit) async {
    // Save current detail state so we can restore it after loading
    final currentState = state;
    emit(AssignedProjectLoading());
    try {
      final token = await _getToken();
      if (token == null) {
        emit(AssignedProjectError("Unauthenticated"));
        return;
      }

      final success = await repository.updateProjectStatus(token, event.projectId, event.newStatus);
      if (success) {
        emit(AssignedProjectStatusUpdated("Status updated successfully!"));
        // Re-fetch details to update UI
        add(FetchProjectDetails(event.projectId));
      } else {
        emit(AssignedProjectError("Failed to update status. Mock endpoint may be incorrect."));
        if (currentState is AssignedProjectDetailLoaded) {
           emit(currentState); // Restore state
        }
      }
    } catch (e) {
      emit(AssignedProjectError(e.toString()));
      if (currentState is AssignedProjectDetailLoaded) {
         emit(currentState); // Restore state
      }
    }
  }
}
