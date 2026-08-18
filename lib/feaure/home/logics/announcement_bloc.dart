import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/repositories/announcement_repository.dart';
import 'announcement_event.dart';
import 'announcement_state.dart';

class AnnouncementBloc extends Bloc<AnnouncementEvent, AnnouncementState> {
  final AnnouncementRepository repository;

  AnnouncementBloc(this.repository) : super(AnnouncementInitial()) {
    on<FetchAnnouncementsEvent>(_onFetchAnnouncements);
  }

  Future<void> _onFetchAnnouncements(
      FetchAnnouncementsEvent event, Emitter<AnnouncementState> emit) async {
    emit(AnnouncementLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token') ?? '';
      
      final response = await repository.getAnnouncements(token);
      if (response.status == true) {
        emit(AnnouncementLoaded(response.data?.announcements ?? []));
      } else {
        emit(AnnouncementError(response.message ?? 'Failed to fetch announcements'));
      }
    } catch (e) {
      emit(AnnouncementError(e.toString()));
    }
  }
}
