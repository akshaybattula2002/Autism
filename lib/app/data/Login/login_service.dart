import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';

class LoginService {
  final NetworkApiService _networkApiService = NetworkApiService();

  /// Login with either email or phone
  Future<Map<String, dynamic>> login({
    required String emailOrPhone,
  }) async {
    try {
      // Send input directly, no modification
      final emailMobile = emailOrPhone;

      // --- Call the API ---
      http.Response response = await _networkApiService.postApiRaw(
        url: AppUrl.login,
        formData: {
          "email_mobile": emailMobile,
        },
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return data;
      } else {
        throw Exception(data['message'] ?? "Login failed");
      }
    } catch (e) {
      throw Exception("Error during login: $e");
    }
  }
}
