import 'dart:convert';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../api_helper/response/exception.dart';

class ProfessionService {
  final NetworkApiService _apiService = NetworkApiService();

  /// Fetch list of professions from API
  Future<List<String>> fetchProfessions() async {
    try {
      final response = await _apiService.postApiRaw(
        url: AppUrl.fetchProfession,
        formData: {}, // Empty POST body
      );

      print("=== Fetch Professions API Response ===");
      print(response.body);
      print("=====================================");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'success' && data['data'] is List) {
          final List<dynamic> professionList = data['data'];
          // Only return the 'name' field
          return professionList.map((e) => e['name'].toString()).toList();
        } else {
          throw FetchDataException(
            "Invalid response format: 'data' key missing or not a list",
          );
        }
      } else {
        throw FetchDataException(
          "Failed to fetch professions, status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error fetching professions: $e");
    }
  }
}
