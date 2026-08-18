import 'package:lifeinfotech_ams/feaure/auth/data/services/auth_service.dart';

class AwardsService {
  final AuthService authService;

  AwardsService(this.authService);

  Future<Map<String, dynamic>> getAwards(String token, {int page = 1}) async {
    return await authService.getWithToken("awards?page=$page", token);
  }
}
