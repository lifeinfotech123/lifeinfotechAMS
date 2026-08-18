import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/repositories/banner_repository.dart';
import 'banner_event.dart';
import 'banner_state.dart';

class BannerBloc extends Bloc<BannerEvent, BannerState> {
  final BannerRepository repository;

  BannerBloc(this.repository) : super(BannerInitial()) {
    on<FetchBannersEvent>(_onFetchBanners);
  }

  Future<void> _onFetchBanners(
      FetchBannersEvent event, Emitter<BannerState> emit) async {
    emit(BannerLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token') ?? '';
      
      final response = await repository.getBanners(token);
      if (response.success == true) {
        emit(BannerLoaded(response.data ?? []));
      } else {
        emit(BannerError(response.message ?? 'Failed to fetch banners'));
      }
    } catch (e) {
      emit(BannerError(e.toString()));
    }
  }
}
