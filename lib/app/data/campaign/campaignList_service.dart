import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';
import '../../model/camapaign_model.dart';

class CampaignListService {
  final NetworkApiService _apiService = NetworkApiService();


  /// Fetch campaign list using POST – formData is passed from controller
  Future<List<Campaign>> fetchCampaignList(Map<String, dynamic> formData) async {
    try {
      // Make the API call to fetch campaigns
      final response = await _apiService.postApiRaw(
        url: AppUrl.campaignList,  // Ensure the correct API URL is used here
        formData: formData,        // Pass form data from controller
      );

      print("=== Fetch Campaign List API Response ===");
      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");
      print("========================================");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Check if 'data' exists and is a List
        if (data['data'] != null && data['data'] is List) {
          final List<dynamic> campaignList = data['data'];

          // Map each JSON object into a Campaign model instance
          final campaigns = campaignList.map((json) => Campaign.fromJson(json)).toList();

          print("Fetched ${campaigns.length} campaigns successfully.");
          return campaigns;
        } else {
          // Throw exception if 'data' is not a List or is missing
          throw FetchDataException(
            "Invalid response format: 'data' key missing or not a list. Response: $data",
          );
        }
      } else {
        // Handle unsuccessful response status code
        throw FetchDataException(
          "Failed to fetch campaign list, status code: ${response.statusCode}. Response Body: ${response.body}",
        );
      }
    } catch (e, stackTrace) {
      // Handle any errors that occur during the fetch operation
      if (e is FetchDataException) {
        print("StackTrace: $stackTrace");
        rethrow;
      }
      // For other errors, log the error details including the stack trace
      print("Unexpected error occurred while fetching campaign list.");
      print("Error: $e");
      print("StackTrace: $stackTrace");
      throw FetchDataException("Error fetching campaign list: $e");
    }
  }
}
