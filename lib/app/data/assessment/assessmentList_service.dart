import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../model/assessmentList_model.dart';
import '../../api_helper/response/exception.dart';

class AssessmentListService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  // Fetch all assessments
  Future<List<AssessmentItem>> getAssessments() async {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null) throw FetchDataException("User ID not found");

      final response = await _apiService.postApiRaw(
        url: AppUrl.assessmentList,
        formData: {}, // API endpoint for list
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final AssessmentListResponse listResponse =
        AssessmentListResponse.fromJson(data);

        if (listResponse.status.toLowerCase() == 'success') {
          return listResponse.data;
        } else {
          throw FetchDataException(
              "API Error: ${listResponse.message}");
        }
      } else {
        throw FetchDataException(
            "Failed to fetch assessments: ${response.statusCode}");
      }
    } catch (e) {
      throw FetchDataException("Error fetching assessments: $e");
    }
  }
}
