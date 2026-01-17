import 'dart:convert';
import 'package:autism/app/constants/api_urls.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../../api_helper/network/api_helper.dart';
import '../../api_helper/response/exception.dart';

class UpdateSocialMediaService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  Future<Map<String, dynamic>> updateSocialLinks({
    required String id,
    String? instagram,
    String? facebook,
    String? twitter,
    String? linkedin,
  }) async {
    try {
      print("API URL: ${AppUrl.ngoSocialMediaSave}");

      String? userId = await _secureStorage.read(key: "user_id");

      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found");
      }

      final Map<String, dynamic> formData = {
        "id": id,
        "app_user_id": userId,
        "instagram": instagram ?? "",
        "facebook": facebook ?? "",
        "twitter": twitter ?? "",
        "linkedin": linkedin ?? "",
      };
      print("API URL: ${AppUrl.ngoSocialMediaSave}");

      http.Response response = await _apiService.postApiRaw(
        url: AppUrl.ngoSocialMediaSave,
        formData: formData,
      );

      final jsonData = json.decode(response.body);
      final status = jsonData["status"];

      if (status == true || status == "success") {
        return jsonData;
      } else {
        throw FetchDataException(jsonData["message"] ?? "Failed to update");
      }
    } catch (e) {
      throw FetchDataException(e.toString());
    }
  }
}
