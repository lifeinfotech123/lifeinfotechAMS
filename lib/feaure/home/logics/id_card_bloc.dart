import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/repositories/id_card_repositeries.dart';
import 'id_card.state.dart';
import 'id_card_event.dart';



class IdCardBloc extends Bloc<IdCardEvent, IdCardState> {
  final IdCardRepository repository;

  IdCardBloc({
    required this.repository,
  }) : super(IdCardInitial()) {
    on<FetchIdCard>(_fetchIdCard);
  }

  Future<void> _fetchIdCard(
      FetchIdCard event,
      Emitter<IdCardState> emit,
      ) async {
    emit(IdCardLoading());

    try {
      String? token = event.token;
      
      if (token == null || token.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        token = prefs.getString('access_token');
      }

      if (token == null || token.isEmpty) {
        emit(IdCardError(message: 'No access token found'));
        return;
      }

      final result = await repository.getIdCard(token);

      if (result.success) {
        emit(
          IdCardLoaded(
            idCard: result,
          ),
        );
      } else {
        emit(
          IdCardError(
            message: result.message,
          ),
        );
      }
    } catch (e) {
      emit(
        IdCardError(
          message: e.toString(),
        ),
      );
    }
  }
}