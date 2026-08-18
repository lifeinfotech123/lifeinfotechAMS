import '../models/awards_model.dart';
import '../services/awards_service.dart';

class AwardsRepository {
  final AwardsService awardsService;

  AwardsRepository(this.awardsService);

  Future<AwardsResponse> getAwards(String token, {int page = 1}) async {
    final response = await awardsService.getAwards(token, page: page);
    return AwardsResponse.fromJson(response);
  }
}
