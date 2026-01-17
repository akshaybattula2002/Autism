import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';

class ChildDeleteService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// Delete a child using child_id and user_id
  Future<bool> deleteChild(String childId) async {
    try {
      // Read user_id from secure storage
      String? userId = await _storage.read(key: "user_id");

      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage");
      }

      // Form data to send
      Map<String, dynamic> formData = {
        "user_id": userId,
        "id": childId,
      };

      final response = await _apiService.postApiRaw(
        url: AppUrl.childDelete, // make sure you define this in your API URLs
        formData: formData,
      );

      print("=== Delete Child API Response ===");
      print(response.body);
      print("=================================");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == true) {
          return true;
        } else {
          throw FetchDataException(data['message'] ?? "Failed to delete child");
        }
      } else {
        throw FetchDataException(
          "Failed to delete child, status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error deleting child: $e");
    }
  }
}
