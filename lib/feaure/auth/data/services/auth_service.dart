import 'dart:convert';
import 'package:http/http.dart' as http;


class AuthService {
  final String baseUrl = "https://manavadhikarindia.com/api";

  Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse("$baseUrl/$endpoint"),
      body: body,
    );

    // helpful debug print
    print("POST $baseUrl/$endpoint -> status ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception("Network error ${response.statusCode}");
    }
  }
}
