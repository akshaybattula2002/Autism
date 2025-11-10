import 'dart:convert';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';

class SaveBranchApiService {
  final NetworkApiService _apiService = NetworkApiService();

  /// Save or update a branch
  /// If [branchId] is provided, the branch will be updated
  Future<Map<String, dynamic>> saveBranch({
    required String userId,
    required String branchLocation,
    required String branchAddress,
    required String country,
    required String state,
    required String pincode,
    required String url,
    required String latLog,
    required String branchEmail,
    String? branchMobile,
    required String contactPerson,
    String? branchId, // <-- Optional branch ID for edit
  }) async {
    try {
      final Map<String, String> body = {
        'user_id': userId,
        'branch_location': branchLocation,
        'branch_address': branchAddress,
        'country': country,
        'state': state,
        'pincode': pincode,
        'url': url,
        'lat_log': latLog,
        'branch_email': branchEmail,
        'branch_mobile': branchMobile ?? '',
        'contact_person': contactPerson,
      };

      // Include branch_id only if editing
      if (branchId != null && branchId.isNotEmpty) {
        body['id'] = branchId;
      }

      print("=== Save Branch API Request ===");
      print("URL: ${AppUrl.branchSave}");
      print("Body: $body");
      print("===============================");

      // Call API
      final response = await _apiService.postApiRaw(
        url: AppUrl.branchSave,
        formData: body,
      );

      print("=== Raw API Response ===");
      print(response.body);
      print("=======================");

      // Decode JSON response
      final Map<String, dynamic> jsonResponse = json.decode(response.body);

      return jsonResponse;
    } catch (e, stacktrace) {
      print("=== Exception while calling Save Branch API ===");
      print(e);
      print(stacktrace);
      print("===============================================");
      rethrow;
    }
  }
}
