import 'package:lifeinfotech_ams/feaure/auth/data/services/auth_service.dart';

class AnnouncementService {
  final AuthService authService;

  AnnouncementService(this.authService);

  Future<Map<String, dynamic>> getAnnouncements(String token) async {
    // Using the endpoint as per user's JSON response meta path (announcements)
    // but the user's prompt said anouncements. I'll stick to 'announcements'.
    return await authService.getWithToken("announcements", token);
  }
}
