import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class BirthdayService {
  final String baseUrl = "https://lifeinfotechcrm.co.in/api";

  Future<Map<String, dynamic>> getBirthdays() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token') ?? '';

    final response = await http.get(
      Uri.parse("$baseUrl/birthdays"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    print("GET $baseUrl/birthday -> status ${response.statusCode}");
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      print("Error Body: ${response.body}");
       throw Exception("Network error ${response.statusCode}: ${response.body}");
    }
  }
}
