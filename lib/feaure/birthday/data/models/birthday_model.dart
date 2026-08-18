import 'package:lifeinfotech_ams/feaure/auth/data/model/auth_models.dart';

class BirthdayResponse {
  bool? status;
  String? message;
  Map<String, List<Data>>? data;

  BirthdayResponse({this.status, this.message, this.data});

  BirthdayResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'] is bool ? json['status'] : (json['status']?.toString() == 'true');
    message = json['message'];
    if (json['data'] != null && json['data'] is Map<String, dynamic>) {
      data = {};
      (json['data'] as Map<String, dynamic>).forEach((key, value) {
        if (value is List) {
          data![key] = value.map((e) => Data.fromJson(e)).toList();
        }
      });
    }
  }
}
