import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/repositories/setting_repository.dart';
import 'office_timing_event.dart';
import 'office_timing_state.dart';

class OfficeTimingBloc extends Bloc<OfficeTimingEvent, OfficeTimingState> {
  final SettingRepository repository;

  OfficeTimingBloc(this.repository) : super(OfficeTimingInitial()) {
    on<FetchCurrentTimingEvent>(_onFetchCurrentTiming);
    on<FetchMonthWiseTimingEvent>(_onFetchMonthWiseTiming);
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<void> _onFetchCurrentTiming(
      FetchCurrentTimingEvent event, Emitter<OfficeTimingState> emit) async {
    emit(OfficeTimingLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(OfficeTimingError('No token found. Please login again.'));
        return;
      }
      final timing = await repository.fetchCurrentTiming(token);
      emit(OfficeTimingLoaded(timing));
    } catch (e) {
      emit(OfficeTimingError(e.toString()));
    }
  }

  Future<void> _onFetchMonthWiseTiming(
      FetchMonthWiseTimingEvent event, Emitter<OfficeTimingState> emit) async {
    emit(OfficeTimingLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(OfficeTimingError('No token found. Please login again.'));
        return;
      }
      final timing = await repository.fetchMonthWiseTiming(token, event.month, event.year);
      emit(OfficeTimingLoaded(timing));
    } catch (e) {
      emit(OfficeTimingError(e.toString()));
    }
  }
}
