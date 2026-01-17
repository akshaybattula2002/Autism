import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../model/branch_model.dart';
import '../../api_helper/response/exception.dart';

class BranchDetailsService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// Fetch branch details directly from API
  Future<List<Branch>> fetchBranchDetails({required String branchId}) async
  {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found.");
      }

      final response = await _apiService.postApiRaw(
        url: AppUrl.branchList,
        formData: {
          // 'app_user_id': userId,
          'id': branchId,
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['lists'] != null && data['lists'] is List) {
          // Directly convert all items in the 'lists' array to Branch objects
          return (data['lists'] as List)
              .map((branchJson) => Branch.fromJson(branchJson))
              .toList();
        } else {
          throw FetchDataException("No branch data found");
        }
      } else {
        throw FetchDataException(
            "Failed to fetch branch details, status code: ${response.statusCode}");
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error fetching branch details: $e");
    }
  }


  /// Delete a branch by ID
  Future<bool> deleteBranch({required String branchId}) async {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found.");
      }

      final response = await _apiService.postApiRaw(
        url: AppUrl.branchDelete, // Make sure this is defined in AppUrl
        formData: {
          'app_user_id': userId,
          'id': branchId,
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Assuming API returns success field or message
        if (data['success'] == true || data['status'] == "success") {
          return true;
        } else {
          throw FetchDataException(data['message'] ?? "Failed to delete branch");
        }
      } else {
        throw FetchDataException(
            "Failed to delete branch, status code: ${response.statusCode}");
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error deleting branch: $e");
    }
  }
}
