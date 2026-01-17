import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';
import '../../model/childList_model.dart';

class ChildListService {
  final NetworkApiService _apiService = NetworkApiService();

  /// Fetch child list using POST – formData is passed from controller
  Future<List<Child>> fetchChildList(Map<String, dynamic> formData) async {
    try {
      final response = await _apiService.postApiRaw(
        url: AppUrl.childList,
        formData: formData, // ⬅ direct form data passed from controller
      );

      print("=== Fetch Child List API Response ===");
      print(response.body);
      print("====================================");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['lists'] != null && data['lists'] is List) {
          final List<dynamic> childList = data['lists'];
          final children =
          childList.map((json) => Child.fromJson(json)).toList();

          print("Fetched ${children.length} children successfully.");
          return children;
        } else {
          throw FetchDataException(
            "Invalid response format: 'lists' key missing or not a list",
          );
        }
      } else {
        throw FetchDataException(
          "Failed to fetch child list, status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error fetching child list: $e");
    }
  }
}
