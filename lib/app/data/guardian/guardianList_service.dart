import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';
import '../../model/guardianList_model.dart';

class GuardianListService {
  final NetworkApiService _apiService = NetworkApiService();

  /// Fetch guardian list using POST – formData is passed from controller
  Future<List<Guardian>> fetchGuardianList(Map<String, dynamic> formData) async {
    try {
      final response = await _apiService.postApiRaw(
        url: AppUrl.guardianList, // Assuming your API URL for the guardian list
        formData: formData, // Direct form data passed from controller
      );

      // Enhanced debug print for the API response
      print("=== Fetch Guardian List API Response ===");
      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");
      print("========================================");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['lists'] != null && data['lists'] is List) {
          final List<dynamic> guardianList = data['lists'];
          final guardians = guardianList.map((json) => Guardian.fromJson(json)).toList();

          print("Fetched ${guardians.length} guardians successfully.");
          return guardians;
        } else {
          throw FetchDataException(
            "Invalid response format: 'lists' key missing or not a list",
          );
        }
      } else {
        throw FetchDataException(
          "Failed to fetch guardian list, status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      // Handle and rethrow the error with a detailed message
      print("Error fetching guardian list: $e");
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error fetching guardian list: $e");
    }
  }
}
