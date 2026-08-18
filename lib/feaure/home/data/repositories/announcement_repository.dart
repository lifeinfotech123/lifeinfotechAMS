import '../models/announcement_model.dart';
import '../services/announcement_service.dart';

class AnnouncementRepository {
  final AnnouncementService service;

  AnnouncementRepository(this.service);

  Future<AnnouncementResponse> getAnnouncements(String token) async {
    final response = await service.getAnnouncements(token);
    return AnnouncementResponse.fromJson(response);
  }
}
