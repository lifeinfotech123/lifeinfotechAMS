import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/repositories/setting_repository.dart';
import 'letter_event.dart';
import 'letter_state.dart';

class LetterBloc extends Bloc<LetterEvent, LetterState> {
  final SettingRepository repository;

  LetterBloc(this.repository) : super(LetterInitial()) {
    on<FetchLettersEvent>(_onFetchLetters);
    on<FetchLetterDetailEvent>(_onFetchLetterDetail);
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<void> _onFetchLetters(
      FetchLettersEvent event, Emitter<LetterState> emit) async {
    emit(LetterLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(LetterError('No token found. Please login again.'));
        return;
      }
      final letters = await repository.fetchLetters(token);
      emit(LettersLoaded(letters));
    } catch (e) {
      emit(LetterError(e.toString()));
    }
  }

  Future<void> _onFetchLetterDetail(
      FetchLetterDetailEvent event, Emitter<LetterState> emit) async {
    emit(LetterLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(LetterError('No token found. Please login again.'));
        return;
      }
      final letter = await repository.fetchLetterDetail(token, event.id);
      emit(LetterDetailLoaded(letter));
    } catch (e) {
      emit(LetterError(e.toString()));
    }
  }
}
