import 'dart:convert';
import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';
import '../../model/answerDetails_model.dart';

class AnswerDetailsService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// -------------------------------------------------------------
  /// Fetch the Answer Details for a given user and assessment
  /// -------------------------------------------------------------
  Future<List<dynamic>> fetchAnswerDetails(String id) async {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      print("User ID fetched from secure storage: $userId");

      // Now fetch data from API using the passed 'id' (which is likely user_id or child_id)
      final response = await _apiService.postApiRaw(
        url: AppUrl.assessmentDetailsList,
        formData: {
          'user_id': userId,
          'id': id,  // Here, we're passing the 'id' that you fetched from the controller
        },
      );

      if (response.body == null || response.body.isEmpty) {
        throw FetchDataException("API response is empty or null.");
      }

      print("API Response: ${response.body}");

      final raw = json.decode(response.body);

      if (raw is Map && raw.containsKey('responces') && raw['responces'] is List) {
        // Directly returning the entire 'responces' list without any filtering
        var assessmentList = raw['responces'] as List;

        return assessmentList; // Return the full list of assessments
      } else {
        throw FetchDataException("Invalid response format: Missing 'responces' or it's not an array.");
      }
    } catch (e) {
      if (e is SocketException) {
        throw FetchDataException("Network error: Unable to reach the server.");
      } else if (e is FormatException) {
        throw FetchDataException("Invalid response format from the server.");
      } else if (e is FetchDataException) {
        rethrow;
      } else {
        throw FetchDataException("Error fetching answer details: $e");
      }
    }
  }
}
