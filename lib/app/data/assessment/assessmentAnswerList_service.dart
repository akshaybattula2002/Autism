import 'dart:convert';
import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';
import '../../model/answerList_model.dart';
import '../../model/assessment_model.dart'; // import the model where AssessmentResponse is defined

class AssessmentListService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// -------------------------------------------------------------
  /// Fetch the Assessment List for a given user
  /// -------------------------------------------------------------
  Future<AssessmentListResponse> fetchAssessmentList() async {
    try {
      // Fetch the user_id from secure storage
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      // Print the user_id for debugging
      print("User ID fetched from secure storage: $userId");

      // Fetch assessment list based on user_id
      final response = await _apiService.postApiRaw(
        url: AppUrl.assessmentAnswerList, // API URL for the assessment list
        formData: {
          'user_id': userId, // Use only the user_id in the request
        },
      );

      // Check if the response body is null or empty
      if (response.body == null || response.body.isEmpty) {
        throw FetchDataException("API response is empty or null.");
      }

      // Log the raw response for debugging
      print("API Response: ${response.body}");

      // Safely decode the response body
      final raw = json.decode(response.body);

      // Check if the response contains the 'responces' array
      if (raw is Map && raw.containsKey('responces') && raw['responces'] is List) {
        var assessmentList = raw['responces'] as List;

        // Map each item in the response to an AssessmentResponse object
        var assessments = assessmentList.map((item) {
          return AssessmentResponse.fromJson(item);
        }).toList();

        // Return the list wrapped in an AssessmentListResponse object
        return AssessmentListResponse(assessments: assessments);
      } else {
        throw FetchDataException("Invalid response format: Missing 'responces' or it's not an array.");
      }
    } catch (e) {
      if (e is SocketException) {
        throw FetchDataException("Network error: Unable to reach the server.");
      } else if (e is FormatException) {
        throw FetchDataException("Invalid response format from the server.");
      } else if (e is FetchDataException) {
        rethrow; // Re-throw custom exception
      } else {
        throw FetchDataException("Error fetching assessment list: $e");
      }
    }
  }
}
