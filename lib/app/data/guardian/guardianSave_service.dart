import 'dart:io';
import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http_parser/http_parser.dart';
import 'package:http/http.dart' as http;

import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';
import '../../model/guardianList_model.dart';

class GuardianSaveService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  final NetworkApiService _apiService = NetworkApiService();

  /// Save or update guardian details including Aadhaar image
  Future<Guardian> saveGuardian(Map<String, dynamic> formData, File? aadhaarFile) async {
    try {
      print("=== Save Guardian API Call ===");
      print(AppUrl.guardianSave);

      // Get user_id from secure storage
      String? userId = await _storage.read(key: "user_id");
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage");
      }

      // Ensure formData has user_id
      formData.putIfAbsent("user_id", () => userId);

      // Add Aadhaar file if selected
      if (aadhaarFile != null) {
        String fileName = aadhaarFile.path.split('/').last;
        formData['aadhaar_image'] = await http.MultipartFile.fromPath(
          'aadhaar_image',
          aadhaarFile.path,
          contentType: _getContentType(fileName),
        );
        print("Aadhaar file added: $fileName");
      }

      // Send request using NetworkApiService
      final response = await _apiService.postApiRaw(
        url: AppUrl.guardianSave,
        formData: formData,
      );

      print("=== Save Guardian API Response ===");
      print(response.body);
      print("=================================");

      // Parse response
      final Map<String, dynamic> data = json.decode(response.body);
      if (data["status"] == true && data["data"] != null) {
        return Guardian.fromJson(data["data"]);
      } else {
        throw FetchDataException(data["message"] ?? "Failed to save guardian");
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error saving guardian: $e");
    }
  }

  // Helper: determine MIME type based on file extension
  MediaType _getContentType(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return MediaType('image', 'jpeg');
      case 'png':
        return MediaType('image', 'png');
      default:
        return MediaType('application', 'octet-stream');
    }
  }
}
