import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../../data/OTP/otpVerfication_service.dart';

class OtpScreenController extends GetxController {
  final OtpService _otpService = OtpService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  var errorMessage = ''.obs;
  var isLoading = false.obs;
  var otpInput = ''.obs;

  String? contactInfo;
  bool isEmail = false;
  String source = "login"; // default source

  @override
  void onInit() {
    super.onInit();

    if (Get.arguments != null && Get.arguments is Map<String, dynamic>) {
      final args = Get.arguments as Map<String, dynamic>;
      contactInfo = args['contact']?.toString();
      isEmail = contactInfo?.contains('@') ?? false;
      source = args['source']?.toString() ?? 'login';
    }
  }

  /// ✅ Verify OTP and store user info securely
  Future<void> verifyOtp(String otp) async {
    errorMessage.value = '';
    otpInput.value = otp;

    if (otp.trim().isEmpty || otp.trim().length < 4) {
      errorMessage.value = 'Please enter a valid 4-digit OTP.';
      return;
    }

    try {
      isLoading.value = true;

      final response = await _otpService.verifyOtp(
        emailOrPhone: contactInfo ?? '',
        otp: otp.trim(),
      );

      if (response['status'] == 'success') {
        final userData = response['data'] ?? {};
        final branchDetails = response['branchDetails'];

        final userId = userData['id'];
        final userTypeId = userData['user_type_id'];
        final parentId = userData['parent_id'];     // ✅ New field
        String? branchId;

// ✅ Safely handle branchDetails whether it’s a list or a map
        if (branchDetails is List && branchDetails.isNotEmpty) {
          branchId = branchDetails.first['id']?.toString();
        } else if (branchDetails is Map) {
          branchId = branchDetails['id']?.toString();
        }
        final mobile = userData['mobile']?.toString() ?? '';
        final email = userData['email']?.toString() ?? '';
        final userName = response['name']?.toString() ?? ''; // ✅ Get name from response

        // ✅ First clear any previous stored email/phone to avoid stale data
        await _secureStorage.delete(key: 'email');
        await _secureStorage.delete(key: 'phone');
        await _secureStorage.delete(key: 'user_name'); // optional: clear previous name

        // ✅ Save user ID and type ID
        if (userId != null) {
          await _secureStorage.write(key: 'user_id', value: userId.toString());
        }
        if (userTypeId != null && userTypeId.toString().isNotEmpty) {
          await _secureStorage.write(
              key: 'user_type_id', value: userTypeId.toString());
        }
        // ✅ Save parent_id and branch_id if available
        if (parentId != null && parentId.toString().isNotEmpty) {
          await _secureStorage.write(key: 'parent_id', value: parentId.toString());
          print("✅ Saved parentId: $parentId");
        }
        if (branchId != null && branchId.toString().isNotEmpty) {
          await _secureStorage.write(key: 'branch_id', value: branchId.toString());
          print("✅ Saved branchId: $branchId");
        }
        // Save user name if present
        if (userName.isNotEmpty) {
          await _secureStorage.write(key: 'user_name', value: userName);
          print("✅ Saved user name: $userName");
        }
        // ✅ Save updated contact info from API (fresh)
        bool savedSomething = false;
        if (email.isNotEmpty) {
          await _secureStorage.write(key: 'email', value: email);
          print("✅ Saved fresh email: $email");
          savedSomething = true;
        }
        if (mobile.isNotEmpty) {
          await _secureStorage.write(key: 'phone', value: mobile);
          print("✅ Saved fresh phone: $mobile");
          savedSomething = true;
        }

        // ✅ If backend didn’t return either, use fallback contact
        if (!savedSomething && contactInfo != null && contactInfo!.isNotEmpty) {
          if (isEmail) {
            await _secureStorage.write(key: 'email', value: contactInfo);
            print("✅ Saved fallback email: $contactInfo");
          } else {
            await _secureStorage.write(key: 'phone', value: contactInfo);
            print("✅ Saved fallback phone: $contactInfo");
          }
        }

        // ✅ Success feedback
        Get.snackbar(
          'Success',
          response['message'] ?? 'OTP Verified Successfully!',
          backgroundColor: Colors.green.shade600,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );

        // ✅ Navigate based on user type
        if (userTypeId != null) {
          if (userTypeId.toString() == "1") {
            Get.offAllNamed('/dashboard'); // Employee dashboard
          }
          else if (userTypeId.toString() == "2") {
            Get.offAllNamed('/parent-dashboard'); // Parent dashboard
          }
          else {
            // Unknown user type → Go to default create screen
            Get.offAllNamed('/create');
          }
        } else {
          // If no user type found → go to create details
          Get.offAllNamed('/create');
        }

      } else {
        errorMessage.value = response['message'] ?? 'OTP verification failed.';
      }
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  /// Manual OTP submission (for button press)
  void submitOtpManually() {
    if (otpInput.value.isEmpty) {
      errorMessage.value = 'Please enter your OTP above.';
      return;
    }
    verifyOtp(otpInput.value);
  }

  /// Simulated resend OTP (replace with API)
  void resendOtp() {
    Get.snackbar(
      'OTP Sent',
      'A new OTP has been sent to your ${isEmail ? "email" : "phone"}.',
      backgroundColor: Colors.blue.shade600,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
