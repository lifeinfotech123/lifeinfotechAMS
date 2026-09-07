import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/repositories/banner_repository.dart';
import 'banner_event.dart';
import 'banner_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BannerBloc extends Bloc<BannerEvent, BannerState> {
  final BannerRepository repository;

  BannerBloc(this.repository) : super(BannerInitial()) {
    on<FetchBannersEvent>(_fetchBanners);
  }

  Future<void> _fetchBanners(
      FetchBannersEvent event,
      Emitter<BannerState> emit,
      ) async {
    emit(BannerLoading());

    try {
      String? token = event.token;

      // Token event se nahi mila to SharedPreferences se lo
      if (token == null || token.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        token = prefs.getString('access_token');
      }

      // Token check
      if (token == null || token.isEmpty) {
        emit(
          BannerError(
            message: 'No access token found',
          ),
        );
        return;
      }

      print('================================');
      print('FETCHING BANNERS');
      print('TOKEN FOUND');
      print('================================');

      // API call
      final result = await repository.getBanners(token);

      print('================================');
      print('BANNER API SUCCESS: ${result.status}');
      print('BANNER MESSAGE: ${result.message}');
      print('BANNER COUNT: ${result.data.length}');
      print('================================');

      if (result.status) {
        emit(
          BannerLoaded(
            banners: result.data,
          ),
        );
      } else {
        emit(
          BannerError(
            message: result.message,
          ),
        );
      }
    } catch (e) {
      print('================================');
      print('BANNER ERROR');
      print(e);
      print('================================');

      emit(
        BannerError(
          message: e.toString(),
        ),
      );
    }
  }
}
