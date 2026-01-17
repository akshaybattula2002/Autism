import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';

class ChildSaveService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// Save or update child details using form data from controller
  Future<bool> saveChild(Map<String, dynamic> formData) async {
    try {
      print("=== Save Child API Response ===");
      print(AppUrl.childSave);


      // Ensure user_id is added from secure storage if not already in formData
      String? userId = await _storage.read(key: "user_id");
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage");
      }

      // Add user_id to formData if not already present
      if (!formData.containsKey("user_id")) {
        formData["user_id"] = userId;
      }

      final response = await _apiService.postApiRaw(
        url: AppUrl.childSave, // make sure this is defined in API URLs
        formData: formData,
      );

      print("=== Save Child API Response ===");
      print(response.body);
      print("=================================");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == true) {
          return true;
        } else {
          throw FetchDataException(data['message'] ?? "Failed to save child");
        }
      } else {
        throw FetchDataException(
          "Failed to save child, status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error saving child: $e");
    }
  }
}
