import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';

class LocationService {
  final NetworkApiService _networkApiService = NetworkApiService();

  /// Fetch all country-state-city data in one go
  Future<Map<String, dynamic>> fetchLocationData() async {
    try {
      final response = await _networkApiService.postApiRaw(
        url: AppUrl.locationList, // one API for all data
        formData: {},
      );

      final Map<String, dynamic> data = jsonDecode(response.body);

      if (!data.containsKey('lists') || data['lists'] is! List) {
        throw Exception("Invalid response structure");
      }

      List rawList = data['lists'];

      // Organize data
      Map<String, Map<String, List<String>>> locationMap = {};

      for (var item in rawList) {
        String country = item['country_name'];
        String state = item['state_name'];
        String city = item['city_name'];

        if (!locationMap.containsKey(country)) {
          locationMap[country] = {};
        }

        if (!locationMap[country]!.containsKey(state)) {
          locationMap[country]![state] = [];
        }

        if (!locationMap[country]![state]!.contains(city)) {
          locationMap[country]![state]!.add(city);
        }
      }

      return locationMap;
      // The structure will be:
      // {
      //   "India": {
      //     "Maharashtra": ["Mumbai", "Pune"],
      //     "Karnataka": ["Bangalore"],
      //     "Delhi": ["New Delhi"]
      //   },
      //   "USA": {
      //     "California": ["Los Angeles", "San Francisco"]
      //   }
      // }
    } catch (e) {
      throw Exception("Error fetching location data: $e");
    }
  }
}
