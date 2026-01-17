import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../model/contact_model.dart';
import '../../api_helper/response/exception.dart';

class ContactListService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// Fetch all contacts using POST
  Future<List<Contact>> fetchContacts() async {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      final response = await _apiService.postApiRaw(
        url: AppUrl.contactList,
        formData: {'app_user_id': userId},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['lists'] != null && data['lists'] is List) {
          final contacts = (data['lists'] as List)
              .map((json) => Contact.fromJson(json))
              .toList();
          return contacts;
        } else {
          throw FetchDataException("Invalid response format: 'lists' key missing or not a list");
        }
      } else {
        throw FetchDataException("Failed to fetch contacts, status code: ${response.statusCode}");
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error fetching contacts: $e");
    }
  }

  /// Fetch filtered contacts using POST
  Future<List<Contact>> fetchFilteredContacts({
    String? gender,
    String? profession,
    String? type,
  })
  async {
    try {
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      // Build formData dynamically
      final Map<String, String> formData = {
        'app_user_id': userId,
      };
      if (gender != null) formData['gender'] = gender;
      if (profession != null) formData['profession'] = profession;
      if (type != null) formData['type'] = type;

      final response = await _apiService.postApiRaw(
        url: AppUrl.contactList,
        formData: formData,
      );

      print("=== Fetch Filtered Contacts API Response ===");
      print(response.body);
      print("===========================================");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['lists'] != null && data['lists'] is List) {
          final contacts = (data['lists'] as List)
              .map((json) => Contact.fromJson(json))
              .toList();
          print("Fetched ${contacts.length} filtered contacts successfully.");
          return contacts;
        } else {
          throw FetchDataException("Invalid response format: 'lists' key missing or not a list");
        }
      } else {
        throw FetchDataException("Failed to fetch filtered contacts, status code: ${response.statusCode}");
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error fetching filtered contacts: $e");
    }
  }
}
