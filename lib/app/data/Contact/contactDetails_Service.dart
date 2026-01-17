import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import '../../model/contact_model.dart';
import '../../api_helper/response/exception.dart';

class ContactDetailsService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// Fetch contact details using userId and contactId
  Future<Contact> fetchContactDetails({required String contactId}) async {
    try {
      // Get userId from secure storage
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      // POST request with userId and contactId
      final response = await _apiService.postApiRaw(
        url: AppUrl.contactList,
        formData: {
          'app_user_id': userId,
          'id': contactId,  // Pass the contact id to fetch specific record
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['lists'] != null &&
            data['lists'] is List &&
            data['lists'].isNotEmpty) {
          return Contact.fromJson(data['lists'][0]);
        } else {
          throw FetchDataException("Contact details not found");
        }
      } else {
        throw FetchDataException(
            "Failed to fetch contact details, status code: ${response.statusCode}");
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error fetching contact details: $e");
    }
  }



  /// Delete a contact by ID
  Future<bool> deleteContact({required String contactId}) async {
    try {
      // Get userId from secure storage
      final String? userId = await _secureStorage.read(key: 'user_id');
      if (userId == null || userId.isEmpty) {
        throw FetchDataException("User ID not found in secure storage.");
      }

      // POST request to delete contact
      final response = await _apiService.postApiRaw(
        url: AppUrl.contactDelete, // Make sure this is defined in AppUrl
        formData: {
          'app_user_id': userId,
          'id': contactId,
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Assuming API returns a success flag or message
        if (data['success'] == true || data['status'] == "success") {
          return true;
        } else {
          throw FetchDataException(data['message'] ?? "Failed to delete contact");
        }
      } else {
        throw FetchDataException(
            "Failed to delete contact, status code: ${response.statusCode}");
      }
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw FetchDataException("Error deleting contact: $e");
    }
  }

}
