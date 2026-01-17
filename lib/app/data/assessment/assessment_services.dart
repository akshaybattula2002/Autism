import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../model/assessment_model.dart';
import '../../api_helper/response/exception.dart';

class AssessmentService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// -------------------------------------------------------------
  /// Fetch assessment details
  /// -------------------------------------------------------------
  Future<Assessment> fetchAssessmentDetails({required String assessmentId})
  async {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');

      if (userId == null) {
        throw FetchDataException("User ID not found.");
      }

      final response = await _apiService.postApiRaw(
        url: AppUrl.assessmentDetails,
        formData: {
          'app_user_id': userId,
          'assessment_id': assessmentId,
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        print("Fetch Assessment Response: ${json.encode(data)}");

        if (data is List) {
          return Assessment.fromJson(data);
        } else {
          throw FetchDataException("Invalid API response format.");
        }
      } else {
        throw FetchDataException("Failed to load data: ${response.statusCode}");
      }
    } catch (e) {
      throw FetchDataException("Error fetching assessment: $e");
    }
  }
  /// Submit assessment and return API response
  Future<Map<String, dynamic>> submitAssessment({
    required String assessmentId,
    required String childId,
    required Map<String, dynamic> payload,
  })
  async {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');

      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }


      // Ensure arrays are actual JSON arrays
      final List<int> titleIds = List<int>.from(payload['title_ids'] ?? []);
      final List<int> questionIds = List<int>.from(payload['question_ids'] ?? []);
      final List<int> answers = List<int>.from(payload['answers'] ?? []);

      final Map<String, dynamic> requestPayload = {
        "user_id": userId,
        "child_id": childId, // Using '1' as per original code
        "assessment_id": assessmentId,
        "status": payload['status'] ?? "0",
        "title_ids": titleIds,
        "question_ids": questionIds,
        "answers": answers,
      };

      final String apiUrl = AppUrl.assessmentSubmit;
      print("Submitting assessment to URL: $apiUrl");
      print("Payload: ${json.encode(requestPayload)}");

      final response = await _apiService.postApiRawJson(
        url: apiUrl,
        data: requestPayload,
      );

      print("API Response Status: ${response.statusCode}");
      print("API Response Body: ${response.body}");

      if (response.statusCode != 200) {
        throw FetchDataException(
            "Failed to submit assessment, status code: ${response.statusCode}");
      }

      final decodedResponse = json.decode(response.body);
      if (decodedResponse is Map<String, dynamic>) {
        return decodedResponse;
      } else {
        throw FetchDataException("Unexpected API response format");
      }
    } catch (e, stackTrace) {
      print("Error submitting assessment: $e");
      print(stackTrace);
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error submitting assessment: $e");
    }
  }



}
