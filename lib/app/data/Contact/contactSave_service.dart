import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import '../../api_helper/network/api_helper.dart';
import '../../api_helper/response/exception.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../constants/api_urls.dart';

class SaveContactApiService {
  final NetworkApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> saveContact({
    required String userId,
    required String name,
    required String email,
    required String phone,
    required String gender,
    String? profession,
    String? instagram,
    String? facebook,
    String? linkedin,
    String? twitter,
    String? contactId,
  })
  async {
    try {
      final Map<String, String> body = {
        'app_user_id': userId,
        'name': name,
        'email': email,
        'phone': phone,
        'gender': gender,
        if (profession != null) 'profession': profession,
        'insta': instagram ?? '',
        'fb': facebook ?? '',
        'in': linkedin ?? '',
        'x': twitter ?? '',
        'id': contactId ?? '', // Empty id for new contact
      };

      print("=== Save Contact API Request ===");
      print("URL: ${AppUrl.contactSave}");
      print("Body: $body");
      print("===============================");

      // Use postApiRaw to get the raw response
      final response = await _apiService.postApiRaw(
        url: AppUrl.contactSave,
        formData: body,
      );

      print("=== Raw API Response ===");
      print(response.body);
      print("=======================");

      // Decode JSON
      final Map<String, dynamic> jsonResponse = json.decode(response.body);

      // Return parsed response
      return jsonResponse;

    } catch (e, stacktrace) {
      print("=== Exception while calling Save Contact API ===");
      print(e);
      print(stacktrace);
      print("===============================================");
      rethrow;
    }
  }



  Future<Map<String, dynamic>> uploadBulkContacts({
    required String userId,
    required File csvFile,
  })
  async {
    try {
      print("=== Bulk Upload API Request ===");
      print("File Path: ${csvFile.path}");
      print("User ID: $userId");
      print("===============================");

      // Create MultipartFile for CSV
      final multipartFile = await http.MultipartFile.fromPath(
        'file', // key name expected by backend
        csvFile.path,
        contentType: MediaType('text', 'csv'),
      );

      final formData = {
        'app_user_id': userId,
        'file': multipartFile,
      };

      final response = await _apiService.postApiRaw(
        url: AppUrl.bulkContactSave,
        formData: formData,
      );

      print("=== Raw Bulk Upload Response ===");
      print(response.body);
      print("===============================");

      final Map<String, dynamic> jsonResponse = json.decode(response.body);
      return jsonResponse;
    } catch (e, stacktrace) {
      print("=== Exception while calling Bulk Upload API ===");
      print(e);
      print(stacktrace);
      print("===============================================");
      rethrow;
    }
  }
}
