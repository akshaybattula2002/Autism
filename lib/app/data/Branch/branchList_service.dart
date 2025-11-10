import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../model/branch_model.dart';
import '../../api_helper/response/exception.dart';

class BranchService {
  final NetworkApiService _apiService = NetworkApiService();

  /// Fetch branch list using userId
  Future<BranchListResponse> getBranchList({required String userId}) async {
    try {
      final response = await _apiService.postApiRaw(
        url: AppUrl.branchList,
        formData: {'app_user_id': userId},
      );

      print("=== Fetch Branch List API Response ===");
      print(response.body);
      print("=====================================");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['lists'] != null && data['lists'] is List) {
          return BranchListResponse.fromJson(data);
        } else {
          throw FetchDataException("Invalid response format: 'lists' key missing or not a list");
        }
      } else {
        throw FetchDataException(
          "Failed to fetch branches, status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error fetching branches: $e");
    }
  }
}
