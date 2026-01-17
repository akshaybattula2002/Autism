import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';

class DeleteGuardianService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// -------------------------------------------------------------
  /// Delete assessment by ID
  /// -------------------------------------------------------------
  Future<Map<String, dynamic>> deleteGuardian({required String id}) async {
    try {
      // Fetch the user ID from secure storage
      final String? userId = await _secureStorage.read(key: 'user_id');

      // If the user ID is not found in secure storage, throw an exception
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      // Prepare the form data
      final Map<String, dynamic> formData = {
        'user_id': userId,
        'id': id,
      };



      // Call the API to delete the assessment
      final response = await _apiService.postApiRaw(
        url: AppUrl.guardianDelete,
        formData: formData,
      );

      // Handle the API response
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print("Delete  Response: ${json.encode(data)}");

        if (data is Map<String, dynamic>) {
          return data;
        } else {
          throw FetchDataException("Unexpected response format from API.");
        }
      } else {
        throw FetchDataException("Failed to delete guardian: ${response.statusCode}");
      }
    } catch (e, stackTrace) {
      print("Error deleting guardian: $e");
      print(stackTrace);
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error deleting guardian: $e");
    }
  }
}
