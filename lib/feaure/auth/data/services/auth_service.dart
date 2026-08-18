import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  final String baseUrl = "https://lifeinfotechcrm.co.in/api";

  Future<Map<String, dynamic>> postUnauth(String endpoint, Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse("$baseUrl/$endpoint"),
      body: body,
    );

    print("POST $baseUrl/$endpoint -> status ${response.statusCode}");
    
    print("BODY: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception("Network error ${response.statusCode}: ${response.body}");
    }
  }

  Future<Map<String, dynamic>> getWithToken(String endpoint, String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/$endpoint"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
    );

    print("GET $baseUrl/$endpoint -> status ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
       throw Exception("Network error ${response.statusCode}: ${response.body}");
    }
  }

  Future<Map<String, dynamic>> postWithToken(String endpoint, Map<String, dynamic> body, String token) async {
    final response = await http.post(
      Uri.parse("$baseUrl/$endpoint"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
      body: body,
    );

    print("POST $baseUrl/$endpoint -> status ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
       throw Exception("Network error ${response.statusCode}: ${response.body}");
    }
  }

  Future<Map<String, dynamic>> putWithToken(String endpoint, Map<String, dynamic> body, String token) async {
    final response = await http.put(
      Uri.parse("$baseUrl/$endpoint"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
      body: body,
    );

    print("PUT $baseUrl/$endpoint -> status ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
       throw Exception("Network error ${response.statusCode}: ${response.body}");
    }
  }
}
