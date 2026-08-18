import 'package:lifeinfotech_ams/feaure/auth/data/services/auth_service.dart';

class BannerService {
  final AuthService authService;

  BannerService(this.authService);

  Future<Map<String, dynamic>> getBanners(String token) async {
    return await authService.getWithToken("banners", token);
  }
}
