import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';

class ParentDetailsService {
  final NetworkApiService _networkApiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// Save parent details (all fields mandatory except aadhar)
  Future<Map<String, dynamic>> saveParentDetails({
    required String name,
    required String gender,
    required String profession,
    required String address,
    required String state,
    required String city,
    required String pincode,
    required String email,
    required String phone,
    String? aadharFilePath, // <-- optional
    String? id,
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
        'name': name,
        'gender': gender,
        'profession': profession,
        'address': address,
        'state': state,
        'city': city,
        'pincode': pincode,
        'type_id': '2',
        'email': email,
        'phone': phone,
        if (id != null) 'id': id,
      };

      // Add Aadhar file only if provided
      if (aadharFilePath != null && aadharFilePath.isNotEmpty) {
        formData['adhar_image'] = await http.MultipartFile.fromPath("adhar_image", aadharFilePath);
      }

      // ✅ Debug logs for request
      print("========== SENDING PARENT DETAILS ==========");
      formData.forEach((key, value) {
        print("$key : ${value is http.MultipartFile ? 'File: ${value.filename}' : value}");
      });
      print("=============================================");

      // Send request using NetworkApiService
      final response = await _networkApiService.postApiRaw(
        url: AppUrl.saveProfile,
        formData: formData,
      );

      // ✅ Debug logs for response
      print("========== API RESPONSE ==========");
      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");
      print("=================================");

      final Map<String, dynamic> data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == "success") {
        print("✅ Parent details saved successfully!");
        return data;
      } else {
        final errorMessage = data['message'] ?? 'Unknown error';
        print("❌ Error saving parent details: $errorMessage");
        throw Exception(errorMessage);
      }
    } catch (e) {
      print("⚠️ Exception occurred while saving parent details: $e");
      rethrow;
    }
  }
}
