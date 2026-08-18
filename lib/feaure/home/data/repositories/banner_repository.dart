import '../models/banner_model.dart';
import '../services/banner_service.dart';

class BannerRepository {
  final BannerService bannerService;

  BannerRepository(this.bannerService);

  Future<BannerModel> getBanners(String token) async {
    final response = await bannerService.getBanners(token);
    return BannerModel.fromJson(response);
  }
}
