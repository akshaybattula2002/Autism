import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';

class CountryService {
  final NetworkApiService _networkApiService = NetworkApiService();

  Future<List<Map<String, dynamic>>> fetchCountryList() async {
    try {
      // Call POST API (no body, no token)
      http.Response response = await _networkApiService.postApiRaw(
        url: AppUrl.countryList, // ← define this in your AppUrl constants
        formData: {},            // empty body
      );

      // Parse response body
      final Map<String, dynamic> data = jsonDecode(response.body);

      if (data.containsKey('lists') && data['lists'] is List) {
        List countries = data['lists'];

        // Convert to a clean List<Map<String, dynamic>>
        return countries.map<Map<String, dynamic>>((item) {
          return {
            'id': item['id'],
            'code': '+${item['phone_code']}',
            'name': item['country_name'],
            'country_code': item['country_code'],
          };
        }).toList();
      } else {
        throw Exception("Invalid response structure");
      }
    } catch (e) {
      throw Exception("Error fetching country list: $e");
    }
  }
}
