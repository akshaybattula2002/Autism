import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../../data/Login/countries_service.dart';
import '../../../../data/Login/google_service.dart';
import '../../../../data/Login/login_service.dart';

class LoginScreenController extends GetxController {
  final TextEditingController emailOrPhoneController = TextEditingController();
  final CountryService _countryService = CountryService();
  final LoginService _loginService = LoginService();
  final GoogleSignInService _googleService = GoogleSignInService(); // 👈 added

  var isEmailSelected = true.obs;
  var errorMessage = ''.obs;
  var countries = <Map<String, String>>[].obs;
  var selectedCountryCode = '+91'.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCountries();
  }

  Future<void> fetchCountries() async {
    try {
      final result = await _countryService.fetchCountryList();
      countries.value = result.map((e) => {
        'code': e['code'].toString(),
        'name': e['name'].toString(),
      }).toList();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  void toggleLoginMethod(bool isEmail) {
    isEmailSelected.value = isEmail;
    emailOrPhoneController.clear();
    errorMessage.value = '';
  }

  Future<void> continueToOtp() async {
    final input = emailOrPhoneController.text.trim();
    errorMessage.value = '';

    print('---------------- LOGIN DEBUG ----------------');
    print('📝 User input: $input');
    print('📞 Selected country code: ${selectedCountryCode.value}');
    print('📧 Login type: ${isEmailSelected.value ? 'Email' : 'Phone'}');

    if (input.isEmpty) {
      errorMessage.value = isEmailSelected.value
          ? 'Please enter your email address'
          : 'Please enter your phone number';
      print('❌ Error: ${errorMessage.value}');
      return;
    }

    if (isEmailSelected.value) {
      // Validate email
      final emailRegex = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$');
      if (!emailRegex.hasMatch(input)) {
        errorMessage.value = 'Please enter a valid email address';
        print('❌ Error: ${errorMessage.value}');
        return;
      }
    } else {
      // Validate phone number only (digits, 6-20 characters)
      if (!RegExp(r'^[0-9]{6,20}$').hasMatch(input)) {
        errorMessage.value = 'Please enter a valid phone number';
        print('❌ Error: ${errorMessage.value}');
        return;
      }
    }

    try {
      isLoading.value = true;

      // Remove '+' from country code and prepend to number
      final countryCodeWithoutPlus = selectedCountryCode.value.replaceAll('+', '');
      String fullNumber = isEmailSelected.value
          ? input
          : '$countryCodeWithoutPlus$input';

      print('📨 Sending to API: $fullNumber');

      final response = await _loginService.login(
        emailOrPhone: fullNumber,
        // countryCode: isEmailSelected.value ? null : countryCodeWithoutPlus,
      );

      print('✅ API Response: $response');

      if (response['status'] == 'success') {
        Get.snackbar(
          'OTP Sent',
          'An OTP has been sent to your ${isEmailSelected.value ? 'email' : 'phone'}.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade600,
          colorText: Colors.white,
        );

        Get.toNamed('/otp-screen', arguments: {
          'contact': fullNumber,
          'source': 'login',
          'otp': response['otp'],
          'user': response['data'],
        });
      } else {
        errorMessage.value = response['message'] ?? 'Login failed';
        print('⚠️ API Error Message: ${errorMessage.value}');
      }
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      print('💥 Exception: $e');
    } finally {
      isLoading.value = false;
      print('---------------------------------------------');
    }
  }





  Future<void> loginWithGoogle() async {
    isLoading.value = true;
    try {
      final idToken = await _googleService.signInAndGetIdToken();

      if (idToken != null) {
        print('✅ Google ID Token: $idToken');
        Get.snackbar(
          'Google Sign-In Successful',
          'Fetched ID Token successfully!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade600,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
          instantInit: false,
        );

        // 🔜 Later: send this token to Laravel backend
        // final response = await _loginService.googleLogin(idToken);
      } else {
        Get.snackbar(
          'Google Sign-In',
          'Sign-in canceled by user.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange.shade600,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Google Sign-In Failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }




  @override
  void onClose() {
    emailOrPhoneController.dispose();
    super.onClose();
  }
}
