import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../model/contact_model.dart';
import '../../api_helper/response/exception.dart';

class ContactListService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// Fetch contacts using POST, including userId from secure storage
  Future<List<Contact>> fetchContacts() async {
    try {
      // Get userId from secure storage
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      final response = await _apiService.postApiRaw(
        url: AppUrl.contactList,
        formData: {'app_user_id': userId}, // pass userId to API
      );

      print("=== Fetch Contacts API Response ===");
      print(response.body);
      print("==================================");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['lists'] != null && data['lists'] is List) {
          final List<dynamic> contactList = data['lists'];
          final contacts = contactList.map((json) => Contact.fromJson(json)).toList();

          print("Fetched ${contacts.length} contacts successfully.");
          return contacts;
        } else {
          throw FetchDataException("Invalid response format: 'lists' key missing or not a list");
        }
      } else {
        throw FetchDataException(
          "Failed to fetch contacts, status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error fetching contacts: $e");
    }
  }
}
