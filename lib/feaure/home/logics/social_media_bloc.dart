import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// import '../repository/social_media_repository.dart';
import '../data/repositories/social_medio_repositeries.dart';
import 'social_media_event.dart';
import 'social_media_state.dart';

class SocialMediaBloc
    extends Bloc<SocialMediaEvent, SocialMediaState> {
  final SocialMediaRepository repository;

  SocialMediaBloc(this.repository)
      : super(SocialMediaInitial()) {
    on<GetSocialMediaEvent>(_onGetSocialMedia);
  }

  // ==========================================================
  // GET TOKEN
  // ==========================================================

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('access_token');

    debugPrint(
      "SOCIAL MEDIA TOKEN EXISTS: "
          "${token != null && token.isNotEmpty}",
    );

    return token;
  }

  // ==========================================================
  // GET SOCIAL MEDIA
  // ==========================================================

  Future<void> _onGetSocialMedia(
      GetSocialMediaEvent event,
      Emitter<SocialMediaState> emit,
      ) async {
    emit(SocialMediaLoading());

    try {
      final token = await _getToken();

      if (token == null || token.isEmpty) {
        emit(
          SocialMediaFailure(
            'No token found. Please login again.',
          ),
        );
        return;
      }

      final result = await repository.getSocialMedia(
        token,
        page: event.page,
      );

      if (result.success) {
        emit(
          SocialMediaSuccess(
            response: result,
          ),
        );
      } else {
        emit(
          SocialMediaFailure(
            result.message,
          ),
        );
      }
    } catch (e) {
      debugPrint(
        "SOCIAL MEDIA ERROR: $e",
      );

      emit(
        SocialMediaFailure(
          e.toString(),
        ),
      );
    }
  }
}