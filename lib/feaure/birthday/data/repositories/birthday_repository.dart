import '../models/birthday_model.dart';
import '../services/birthday_service.dart';

class BirthdayRepository {
  final BirthdayService service;

  BirthdayRepository(this.service);

  Future<BirthdayResponse> getBirthdays() async {
    final Map<String, dynamic> response = await service.getBirthdays();
    return BirthdayResponse.fromJson(response);
  }
}
