import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';

class OtpService {
  final NetworkApiService _networkApiService = NetworkApiService();

  /// Verify OTP with either email or phone
  Future<Map<String, dynamic>> verifyOtp({
    required String emailOrPhone,
    required String otp,
  }) async {
    try {
      if (emailOrPhone.isEmpty) {
        throw Exception("Email or phone is required");
      }

      if (otp.isEmpty) {
        throw Exception("OTP is required");
      }

      // Sanitize input
      final sanitizedInput = emailOrPhone.trim();
      final sanitizedOtp = otp.trim();

      print('Sending OTP verification request: email_mobile=$sanitizedInput, otp=$sanitizedOtp');

      // --- Call the API ---
      http.Response response = await _networkApiService.postApiRaw(
        url: AppUrl.verifyOtp, // define endpoint in AppUrl
        formData: {
          "email_mobile": sanitizedInput,
          "otp": sanitizedOtp,
        },
      );

      print('Raw API response: ${response.body}');
      print('Status code: ${response.statusCode}');

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        print('OTP verification successful: $data');
        return data;
      } else {
        print('OTP verification failed: $data');
        throw Exception(data['message'] ?? "OTP verification failed");
      }
    } catch (e, stacktrace) {
      print('Error during OTP verification: $e');
      print(stacktrace);
      throw Exception("Error during OTP verification: $e");
    }
  }
}
