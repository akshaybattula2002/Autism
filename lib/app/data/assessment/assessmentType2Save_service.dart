import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';
import '../../model/assessmentType2_model.dart';

class SaveAssessmentType2Service {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// -------------------------------------------------------------
  /// Save Type 2 assessment details
  /// -------------------------------------------------------------
  Future<Map<String, dynamic>> saveAssessmentType2({
    required String assessmentId,
    required String childId,
    required Map<String, dynamic> payload,
  }) async {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');

      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      // Ensure arrays are actual JSON arrays
      final List<int> titleIds = List<int>.from(payload['title_ids'] ?? []);
      final List<int> questionIds = List<int>.from(payload['question_ids'] ?? []);
      final List<int> answers = List<int>.from(payload['answers'] ?? []);

      // Prepare the request payload
      final Map<String, dynamic> requestPayload = {
        "user_id": userId,
        "child_id": childId,
        "assessment_id": assessmentId,
        "status": payload['status'] ?? "0", // Default status if not provided
        "title_ids": titleIds,
        "question_ids": questionIds,
        "answers": answers,
      };

      final String apiUrl = AppUrl.assessmentSubmitType2;
      print("Submitting Type 2 assessment to URL: $apiUrl");
      print("Payload: ${json.encode(requestPayload)}");

      final response = await _apiService.postApiRawJson(
        url: apiUrl,
        data: requestPayload,
      ).timeout(const Duration(seconds: 30), onTimeout: () {
        throw FetchDataException("The request timed out.");
      });

      print("API Response Status: ${response.statusCode}");
      print("API Response Body: ${response.body}");

      if (response.statusCode != 200) {
        throw FetchDataException(
            "Failed to submit Type 2 assessment, status code: ${response.statusCode}");
      }

      final decodedResponse = json.decode(response.body);
      if (decodedResponse is Map<String, dynamic>) {
        // Return a more meaningful response structure
        return {
          "id": decodedResponse['id'] ?? 0,
          "status": decodedResponse['status'] ?? 'failure',
          "message": decodedResponse['message'] ?? 'An error occurred',
        };
      } else {
        throw FetchDataException("Unexpected API response format for Type 2 assessment submission.");
      }
    } catch (e, stackTrace) {
      print("Error submitting Type 2 assessment: $e");
      print(stackTrace);
      throw FetchDataException("Error submitting Type 2 assessment: $e");
    }
  }
}
