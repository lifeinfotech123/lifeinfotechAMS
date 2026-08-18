import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repositories/birthday_repository.dart';
import 'birthday_event.dart';
import 'birthday_state.dart';

class BirthdayBloc extends Bloc<BirthdayEvent, BirthdayState> {
  final BirthdayRepository repository;

  BirthdayBloc(this.repository) : super(BirthdayInitial()) {
    on<FetchBirthdaysEvent>(_onFetchBirthdays);
  }

  Future<void> _onFetchBirthdays(FetchBirthdaysEvent event, Emitter<BirthdayState> emit) async {
    emit(BirthdayLoading());
    try {
      final response = await repository.getBirthdays();
      emit(BirthdayLoaded(response));
    } catch (e) {
      emit(BirthdayError(e.toString()));
    }
  }
}
