import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ProfileService {
  final NetworkApiService _networkApiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// Save user profile (works for both create and update)
  Future<Map<String, dynamic>> saveProfile({
    String? ngoId, // Optional: for edit mode
    required String ngoName,
    required String organizationType,
    required String pan,
    required String gst,
    required String emp,
    required String branch,
    required String address,
    required String country,
    required String state,
    required String city,
    required String pin,
    required String map,
    http.MultipartFile? logo,
    required String url,
    required String typeId,
    required String personName,
    required String description,
    required String email,
    required String phone,
  }) async {
    try {
      // Fetch app user id from secure storage
      String? appUserId = await _secureStorage.read(key: 'user_id');

      if (appUserId == null) {
        throw Exception("User ID not found in secure storage");
      }

      // Prepare form data
      Map<String, dynamic> formData = {
        'app_user_id': appUserId,
        'organization_type': organizationType,
        'ngo_name': ngoName,
        'pan': pan,
        'gst': gst,
        'emp': emp,
        'branch': branch,
        'address': address,
        'country': country,
        'state': state,
        'city': city,
        'pin': pin,
        'map': map,
        'url': url,
        'type_id': typeId,
        'person_name': personName,
        'description': description,
        'email': email,
        'mobile': phone,
      };

      // Add ngo_id only when in edit mode
      if (ngoId != null && ngoId.isNotEmpty) {
        formData['id'] = ngoId;
        print("🔄 EDIT MODE: Updating NGO with ID: $ngoId");
      } else {
        print("🆕 CREATE MODE: Creating new NGO profile");
      }

      if (logo != null) {
        formData['logo'] = logo;
      }

      // ✅ Print the request data (for debugging)
      print("========== SENDING PROFILE DATA ==========");
      print("MODE: ${ngoId != null ? 'EDIT' : 'CREATE'}");
      formData.forEach((key, value) {
        print("$key : ${value is http.MultipartFile ? 'File: ${value.filename}' : value}");
      });
      print("==========================================");

      // Send data to API
      final response = await _networkApiService.postApiRaw(
        url: AppUrl.saveProfile,
        formData: formData,
      );

      // ✅ Print full response details
      print("========== API RESPONSE ==========");
      print("URL: ${AppUrl.saveProfile}");
      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");
      print("==================================");

      final Map<String, dynamic> data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        if (ngoId != null) {
          print("✅ Profile updated successfully! NGO ID: $ngoId");
        } else {
          print("✅ Profile created successfully!");
        }
        return data;
      } else {
        final errorMessage = data['message'] ?? 'Unknown error';
        if (ngoId != null) {
          print("❌ Error Updating Profile: $errorMessage");
        } else {
          print("❌ Error Creating Profile: $errorMessage");
        }
        throw Exception(errorMessage);
      }
    } catch (e) {
      if (ngoId != null) {
        print("⚠️ Exception occurred while updating profile: $e");
      } else {
        print("⚠️ Exception occurred while creating profile: $e");
      }
      rethrow; // rethrow so caller can handle too
    }
  }
}