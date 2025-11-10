import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ProfilePhoneOrEmailVerifyService {
  final NetworkApiService _networkApiService = NetworkApiService();

  /// Send OTP to email or phone
  Future<Map<String, dynamic>> sendOtp({
    required String emailMobile,
  }) async
  {
    try {

      // Prepare form data
      Map<String, dynamic> formData = {
        'email_mobile': emailMobile,
      };

      final response = await _networkApiService.postApiRaw(
        url: AppUrl.profileSendOtp, // 🔹 Make sure to define this in api_urls.dart
        formData: formData,
      );

      print("Send OTP Response Status Code: ${response.statusCode}");
      print("Send OTP Response Body: ${response.body}");

      final Map<String, dynamic> data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return data;
      } else {
        print("Error Sending OTP: ${data['message'] ?? 'Unknown error'}");
        throw Exception(data['message'] ?? "Failed to send OTP");
      }
    } catch (e) {
      print("Exception occurred while sending OTP: $e");
      rethrow;
    }
  }

  /// Verify OTP for email or phone
  Future<Map<String, dynamic>> verifyOtp({
    required String emailMobile,
    required String otp,
  }) async {
    try {
      // Prepare form data
      Map<String, dynamic> formData = {
        'email_mobile': emailMobile,
        'otp': otp,
      };

      final response = await _networkApiService.postApiRaw(
        url: AppUrl.profileVerifyOtp, // 🔹 Define this in api_urls.dart too
        formData: formData,
      );

      print("Verify OTP Response Status Code: ${response.statusCode}");
      print("Verify OTP Response Body: ${response.body}");

      final Map<String, dynamic> data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return data;
      } else {
        print("Error Verifying OTP: ${data['message'] ?? 'Unknown error'}");
        throw Exception(data['message'] ?? "Failed to verify OTP");
      }
    } catch (e) {
      print("Exception occurred while verifying OTP: $e");
      rethrow;
    }
  }
}
