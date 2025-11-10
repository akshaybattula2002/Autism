import 'dart:convert';
import '../../api_helper/network/api_helper.dart';
import '../../api_helper/response/exception.dart';
import '../../constants/api_urls.dart';

class CsvFileService {
  final NetworkApiService _apiService = NetworkApiService();

  /// Fetches CSV URL from API
  Future<String> fetchCsvFile() async {
    try {
      // getApi returns Uint8List
      final responseBytes = await _apiService.getApi(urll: AppUrl.demoCsv);

      // Decode bytes into UTF-8 string
      final responseString = utf8.decode(responseBytes);

      // Parse JSON string into Map
      final Map<String, dynamic> responseJson = json.decode(responseString);

      // Extract CSV URL
      if (responseJson.containsKey('csv') && responseJson['csv'] != null) {
        final csvUrl = responseJson['csv'].toString();
        print("CSV API Response: $csvUrl"); // Debug
        return csvUrl;
      } else {
        throw FetchDataException("CSV URL not found in API response");
      }
    } catch (e) {
      print("Error fetching CSV: $e");
      throw FetchDataException("Error fetching CSV file: $e");
    }
  }
}
