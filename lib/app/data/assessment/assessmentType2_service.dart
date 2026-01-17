import 'dart:convert';
import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';
import '../../model/assessmentType2_model.dart';

class AssessmentType2Service {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// -------------------------------------------------------------
  /// Fetch Type 2 assessment details
  /// -------------------------------------------------------------
  Future<AssessmentType2> fetchAssessmentType2Details({
    required String assessmentId,
  }) async
  {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      final response = await _apiService.postApiRaw(
        url: AppUrl.assessmentDetails,
        formData: {
          'assessment_id': assessmentId,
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

      // Check if the decoded response is a List
      if (raw is List) {
        if (raw.isNotEmpty) {
          // Parse all titles from the response
          List<AssessmentTitleType2> titles = [];
          for (var item in raw) {
            titles.add(AssessmentTitleType2.fromJson(item));
          }

          // Create ONE AssessmentType2 with all titles
          return AssessmentType2(
            assessmentId: assessmentId,
            titles: titles,
          );
        } else {
          return AssessmentType2(
            assessmentId: assessmentId,
            titles: [], // Return empty assessment
          );
        }
      } else {
        // If response is not a list, check if it's a map with titles
        if (raw is Map<String, dynamic>) {
          if (raw.containsKey('titles')) {
            // Parse titles from the map
            final titlesJson = raw['titles'] as List<dynamic>? ?? [];
            List<AssessmentTitleType2> titles = titlesJson
                .map((item) => AssessmentTitleType2.fromJson(item))
                .toList();

            return AssessmentType2(
              assessmentId: raw['assessment_id']?.toString() ?? assessmentId,
              titles: titles,
            );
          }
        }
        throw FetchDataException("Invalid response format: Expected a list or map but got ${raw.runtimeType}");
      }
    } catch (e) {
      if (e is SocketException) {
        throw FetchDataException("Network error: Unable to reach the server.");
      } else if (e is FormatException) {
        throw FetchDataException("Invalid response format from the server.");
      } else if (e is FetchDataException) {
        rethrow; // Re-throw custom exception
      } else {
        throw FetchDataException("Error fetching Type 2 assessment: $e");
      }
    }
  }

  /// -------------------------------------------------------------
  /// Submit Type 2 assessment details
  /// -------------------------------------------------------------
  Future<Map<String, dynamic>> submitAssessmentType2({
    required String assessmentId,
    required String childId,
    required Map<String, dynamic> payload,
  }) async {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      // Get the values from the payload parameter passed by controller
      final List<int> titleIds = payload['title_ids'] is List
          ? List<int>.from(payload['title_ids'])
          : [];
      final List<int> questionIds = payload['question_ids'] is List
          ? List<int>.from(payload['question_ids'])
          : [];
      final List<int> answers = payload['answers'] is List
          ? List<int>.from(payload['answers'])
          : [];

      // FIX: Use the values from payload parameter, not empty strings
      final Map<String, dynamic> requestPayload = {
        "user_id": userId,
        "child_id": childId,
        "assessment_id": assessmentId,
        'child_name': payload['child_name'] ?? "", // Get from payload
        'infomint': payload['infomint'] ?? "",     // Get from payload
        'relation': payload['relation'] ?? "",     // Get from payload
        'age': payload['age'] ?? "",
        'status': '0',
        "title_ids": titleIds,
        "question_ids": questionIds,
        "answers": answers,
        // Get from payload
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

      // Checking if the response is successful
      if (response.statusCode != 200) {
        throw FetchDataException(
            "Failed to submit Type 2 assessment, status code: ${response.statusCode}");
      }

      // Parsing the response body after successful submission
      final decodedResponse = json.decode(response.body);
      if (decodedResponse is Map<String, dynamic>) {
        return decodedResponse;
      } else {
        throw FetchDataException("Unexpected API response format.");
      }
    } catch (e, stackTrace) {
      print("Error submitting Type 2 assessment: $e");
      print(stackTrace);
      throw FetchDataException("Error submitting Type 2 assessment: $e");
    }
  }
}