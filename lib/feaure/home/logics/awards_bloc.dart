import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/awards_model.dart';
import '../data/repositories/awards_repository.dart';
import 'awards_event.dart';
import 'awards_state.dart';

class AwardsBloc extends Bloc<AwardsEvent, AwardsState> {
  final AwardsRepository repository;

  AwardsBloc(this.repository) : super(AwardsInitial()) {
    on<FetchAwardsEvent>(_onFetchAwards);
  }

  Future<void> _onFetchAwards(
      FetchAwardsEvent event, Emitter<AwardsState> emit) async {
    if (event.page == 1) emit(AwardsLoading());
    
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token') ?? '';
      
      final response = await repository.getAwards(token, page: event.page);
      
      if (response.status == true) {
        final List<AwardItem> awards = response.data?.data ?? [];
        final bool hasReachedMax = response.data?.nextPageUrl == null;
        
        if (event.page == 1) {
          emit(AwardsLoaded(awards: awards, hasReachedMax: hasReachedMax));
        } else {
          final currentState = state;
          if (currentState is AwardsLoaded) {
            emit(AwardsLoaded(
              awards: currentState.awards + awards,
              hasReachedMax: hasReachedMax,
            ));
          }
        }
      } else {
        emit(AwardsError(response.message ?? 'Failed to fetch awards'));
      }
    } catch (e) {
      emit(AwardsError(e.toString()));
    }
  }
}
