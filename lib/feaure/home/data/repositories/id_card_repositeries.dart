import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../auth/data/services/auth_service.dart';
import '../models/id_card_model.dart';
class IdCardRepository {
  final AuthService service;

  IdCardRepository(this.service);

  Future<IdCardModel> getIdCard(String token) async {
    final response = await service.getWithToken(
      "employee/id-card",
      token,
    );

    return IdCardModel.fromJson(response);
  }
}