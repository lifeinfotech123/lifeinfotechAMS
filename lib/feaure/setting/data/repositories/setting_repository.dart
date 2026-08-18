import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../../auth/data/services/auth_service.dart';
import '../models/letter_model.dart';
import '../models/document_model.dart';
import '../models/office_timing_model.dart';

class SettingRepository {
  final AuthService service;

  SettingRepository(this.service);

  /// Letters
  Future<List<LetterModel>> fetchLetters(String token) async {
    final Map<String, dynamic> response = await service.getWithToken("employee/letters", token);
    if (response['success'] == true) {
      final List<dynamic> data = response['data'] ?? [];
      return data.map((json) => LetterModel.fromJson(json)).toList();
    } else {
      throw Exception(response['message'] ?? 'Failed to fetch letters');
    }
  }

  Future<LetterModel> fetchLetterDetail(String token, int id) async {
    final Map<String, dynamic> response = await service.getWithToken("employee/letters/$id", token);
    if (response['success'] == true) {
      return LetterModel.fromJson(response['data']);
    } else {
      throw Exception(response['message'] ?? 'Failed to fetch letter detail');
    }
  }

  /// Documents
  Future<List<DocumentTypeModel>> fetchDocumentTypes(String token) async {
    final Map<String, dynamic> response = await service.getWithToken("employee/document-types", token);
    if (response['success'] == true) {
      final List<dynamic> data = response['data'] ?? [];
      return data.map((json) => DocumentTypeModel.fromJson(json)).toList();
    } else {
      throw Exception(response['message'] ?? 'Failed to fetch document types');
    }
  }

  Future<List<DocumentModel>> fetchDocuments(String token) async {
    final Map<String, dynamic> response = await service.getWithToken("employee/documents", token);
    if (response['success'] == true) {
      final List<dynamic> data = response['data'] ?? [];
      return data.map((json) => DocumentModel.fromJson(json)).toList();
    } else {
      throw Exception(response['message'] ?? 'Failed to fetch documents');
    }
  }

  Future<DocumentModel> uploadDocument(String token, int documentTypeId, File file) async {
    final uri = Uri.parse("${service.baseUrl}/employee/documents");
    var request = http.MultipartRequest('POST', uri);
    
    request.headers.addAll({
      "Authorization": "Bearer $token",
      "Accept": "application/json",
    });

    request.fields['document_type_id'] = documentTypeId.toString();
    
    var multipartFile = await http.MultipartFile.fromPath('file', file.path);
    request.files.add(multipartFile);

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200 || response.statusCode == 201) {
      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      if (jsonResponse['success'] == true) {
        return DocumentModel.fromJson(jsonResponse['data']);
      } else {
        throw Exception(jsonResponse['message'] ?? "Upload failed");
      }
    } else {
      throw Exception("Network error ${response.statusCode}: ${response.body}");
    }
  }

  /// Office Timings
  Future<OfficeTimingModel> fetchCurrentTiming(String token) async {
    final Map<String, dynamic> response = await service.getWithToken("office-timings/current", token);
    if (response['success'] == true) {
      return OfficeTimingModel.fromJson(response['data'] ?? response);
    } else {
      throw Exception(response['message'] ?? 'Office timing not set for current month.');
    }
  }

  Future<OfficeTimingModel> fetchMonthWiseTiming(String token, String month, int year) async {
    final Map<String, dynamic> response = await service.getWithToken("office-timings/month/$month?year=$year", token);
    if (response['success'] == true) {
      return OfficeTimingModel.fromJson(response['data'] ?? response);
    } else {
      throw Exception(response['message'] ?? 'Office timing not found for $month $year.');
    }
  }
}
