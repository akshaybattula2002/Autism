import 'dart:convert';
import 'package:autism/app/constants/api_urls.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../api_helper/response/exception.dart';

class ProfileDetailsService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  Future<Map<String, dynamic>> fetchProfileDetails() async {
    try {
      // Retrieve user_id from secure storage
      String? userId = await _secureStorage.read(key: "user_id");

      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage");
      }

      // Prepare form data
      final Map<String, dynamic> formData = {
        "app_user_id": userId,
      };

      // Call postApiRaw from your NetworkApiService
      http.Response response = await _apiService.postApiRaw(
        url: AppUrl.profileDetails,
        formData: formData,
      );

      // Decode JSON response
      final Map<String, dynamic> jsonData = json.decode(response.body);

      // Check status and return
      if (jsonData["status"] == "success") {
        return jsonData;
      } else {
        throw FetchDataException(jsonData["message"] ?? "Failed to fetch profile data");
      }
    } catch (e) {
      throw FetchDataException(e.toString());
    }
  }
}
