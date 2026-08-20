// import '../models/social_media_model.dart';
import '../../../auth/data/services/auth_service.dart';
import '../models/social_media_model.dart';
// import '../services/auth_service.dart';

class SocialMediaRepository {
  final AuthService service;

  SocialMediaRepository(this.service);

  Future<SocialMediaResponse> getSocialMedia(
      String token, {
        int page = 1,
      }) async {
    final Map<String, dynamic> response =
    await service.getWithToken(
      "social-media?page=$page",
      token,
    );

    return SocialMediaResponse.fromJson(response);
  }
}///  Amrita Kumari

