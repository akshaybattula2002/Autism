import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:quickalert/quickalert.dart';

import '../../../../data/Branch/branchSave_service.dart';
import '../../../../data/ProfileSave/emailPhoneVerify_service.dart';

class AddBranchScreenController extends GetxController {
  // Optional branch data for edit mode
  Map<String, dynamic>? branchData;

  // ----------------- Form Key -----------------
  final formKey = GlobalKey<FormState>();

  // ----------------- Text Controllers -----------------
  final locationController = TextEditingController();
  final websiteController = TextEditingController();
  final contactPersonController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final addressController = TextEditingController();
  final pincodeController = TextEditingController();
  final selectedCountry = TextEditingController();
  final selectedState = TextEditingController();

  // ----------------- Verification Flags -----------------
  var isEmailVerified = false.obs;
  var isMobileVerified = false.obs;

  // ----------------- Input Validity Flags -----------------
  var isEmailValid = false.obs;
  var isMobileValid = false.obs;

  // ----------------- Location -----------------
  var locationFetched = false.obs;
  var fetchedLocation = ''.obs;

  // ----------------- Services -----------------
  final SaveBranchApiService _apiService = SaveBranchApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final ProfilePhoneOrEmailVerifyService _otpService = ProfilePhoneOrEmailVerifyService();

  @override
  void onInit() {
    super.onInit();

    // Check if branch data is passed for edit mode
    final args = Get.arguments;
    if (args != null && args['branchData'] != null) {
      branchData = Map<String, dynamic>.from(args['branchData']);
      _populateFields(branchData!);
    }
  }

  void _populateFields(Map<String, dynamic> data) {
    locationController.text = data['branchLocation'] ?? '';
    websiteController.text = data['url'] ?? '';
    contactPersonController.text = data['contactPerson'] ?? '';
    emailController.text = data['branchEmail'] ?? '';
    mobileController.text = data['branchMobile'] ?? '';
    addressController.text = data['branchAddress'] ?? '';
    pincodeController.text = data['pincode'] ?? '';
    selectedCountry.text = data['country'] ?? '';
    selectedState.text = data['state'] ?? '';
    fetchedLocation.value = data['latLog'] ?? '';
    if (fetchedLocation.isNotEmpty) locationFetched.value = true;

    // For existing branch, consider email/mobile already verified
    isEmailVerified.value = true;
    isMobileVerified.value = true;
    isEmailValid.value = emailController.text.isNotEmpty;
    isMobileValid.value = mobileController.text.isNotEmpty;
  }

  // ----------------- Fetch Location -----------------

  void fetchLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar("Location Disabled", "Please enable location services.");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar("Permission Denied", "Location permission is required.");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar(
          "Permission Denied",
          "Location permission permanently denied. Enable it from settings.",
        );
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      fetchedLocation.value =
      "Lat: ${position.latitude}, Long: ${position.longitude}";
      locationFetched.value = true;

      Get.snackbar(
        "Location Fetched",
        fetchedLocation.value,
        backgroundColor: Colors.green.shade600,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch location: ${e.toString()}",
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white);
      locationFetched.value = false;
    }
  }

  // ----------------- Email Verification -----------------
  void verifyEmail() async {
    if (!isEmailValid.value) return;
    final email = emailController.text.trim();
    try {
      final sendResponse = await _otpService.sendOtp(emailMobile: email);
      final message = (sendResponse['message'] ?? '').toString().toLowerCase();
      final status = (sendResponse['status'] ?? '').toString().toLowerCase();
      if (message.contains('exist') || message.contains('already') || status == 'error') {
        await QuickAlert.show(
          context: Get.context!,
          type: QuickAlertType.error,
          title: "Email Already Exists",
          text: sendResponse['message'] ?? "This email is already registered.",
          confirmBtnText: "OK",
        );
        return;
      }
      Get.snackbar(
        "OTP Sent",
        sendResponse['message'] ?? "OTP sent to $email",
        backgroundColor: Colors.blue.shade600,
        colorText: Colors.white,
      );
      final otp = await _showOtpDialog(
        title: "Verify Email OTP",
        label: "Enter OTP sent to $email",
      );
      if (otp == null) return;
      final verifyResponse = await _otpService.verifyOtp(emailMobile: email, otp: otp);
      if ((verifyResponse['status'] ?? '').toString().toLowerCase() == "success") {
        isEmailVerified.value = true;
        Get.snackbar(
          "Verified",
          verifyResponse['message'] ?? "Email verified successfully!",
          backgroundColor: Colors.green.shade600,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Verification Failed",
          verifyResponse['message'] ?? "Invalid OTP. Please try again.",
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to verify email. ${e.toString()}",
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
      );
    }
  }

  // ----------------- Mobile Verification -----------------
  void verifyMobile() async {
    if (!isMobileValid.value) return;
    final mobile = mobileController.text.trim();
    try {
      final sendResponse = await _otpService.sendOtp(emailMobile: mobile);
      final message = (sendResponse['message'] ?? '').toString().toLowerCase();
      final status = (sendResponse['status'] ?? '').toString().toLowerCase();
      if (message.contains('exist') || message.contains('already') || status == 'error') {
        await QuickAlert.show(
          context: Get.context!,
          type: QuickAlertType.error,
          title: "Mobile Number Already Exists",
          text: sendResponse['message'] ?? "This mobile number is already registered.",
          confirmBtnText: "OK",
        );
        return;
      }
      Get.snackbar(
        "OTP Sent",
        sendResponse['message'] ?? "OTP sent to $mobile",
        backgroundColor: Colors.blue.shade600,
        colorText: Colors.white,
      );
      final otp = await _showOtpDialog(
        title: "Verify Mobile OTP",
        label: "Enter OTP sent to $mobile",
      );
      if (otp == null) return;
      final verifyResponse = await _otpService.verifyOtp(emailMobile: mobile, otp: otp);
      if ((verifyResponse['status'] ?? '').toString().toLowerCase() == "success") {
        isMobileVerified.value = true;
        Get.snackbar(
          "Verified",
          verifyResponse['message'] ?? "Mobile number verified successfully!",
          backgroundColor: Colors.green.shade600,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Verification Failed",
          verifyResponse['message'] ?? "Invalid OTP. Please try again.",
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to verify mobile. ${e.toString()}",
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
      );
    }
  }

  // ----------------- QuickAlert OTP Dialog -----------------
  Future<String?> _showOtpDialog({required String title, required String label}) async {
    final otpController = TextEditingController();
    String? otpValue;
    await QuickAlert.show(
      context: Get.context!,
      type: QuickAlertType.custom,
      title: title,
      confirmBtnText: "Verify",
      cancelBtnText: "Cancel",
      showCancelBtn: true,
      widget: TextField(
        controller: otpController,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
      onConfirmBtnTap: () {
        final otp = otpController.text.trim();
        if (otp.isEmpty) {
          Get.snackbar(
            "Error",
            "Please enter the OTP",
            backgroundColor: Colors.red.shade600,
            colorText: Colors.white,
          );
          return;
        }
        otpValue = otp;
        Get.back(); // close QuickAlert
      },
      onCancelBtnTap: () {
        Get.back();
      },
    );
    return otpValue;
  }

  // ----------------- Form Submission -----------------
  Future<void> submitForm() async {
    if (!formKey.currentState!.validate()) {
      Get.snackbar(
        "Error",
        "Please fill all required fields correctly.",
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
      );
      return;
    }

    try {
      final userId = await _secureStorage.read(key: 'user_id');
      if (userId == null) {
        Get.snackbar(
          "Error",
          "User not found. Please login again.",
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
        );
        return;
      }

      // Send API request
      final response = await _apiService.saveBranch(
        userId: userId,
        branchId: branchData?['id'], // Pass id for edit mode
        branchLocation: locationController.text,
        branchAddress: addressController.text,
        country: selectedCountry.text,
        state: selectedState.text,
        pincode: pincodeController.text,
        url: websiteController.text,
        latLog: fetchedLocation.value,
        branchEmail: emailController.text,
        branchMobile: mobileController.text,
        contactPerson: contactPersonController.text,
      );

      // Parse response
      // Parse response
      final status = response['status']?.toString().toLowerCase() ?? 'error';
      final message = response['message']?.toString() ?? '';
      final errors = response['errors'];

// Handle success case
      if (status == "success") {
        String successMessage = branchData != null
            ? (message.isNotEmpty ? message : "Branch updated successfully!")
            : (message.isNotEmpty ? message : "Branch created successfully!");

        Future.delayed(const Duration(milliseconds: 100), () {
          Get.snackbar(
            "Success",
            successMessage,
            backgroundColor: Colors.green.shade600,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 3),
          );
        });

        await Future.delayed(const Duration(seconds: 1));
        Get.back();
      }

// Handle validation or error cases
      else if (status == "validation_error" && errors is Map) {
        // Combine all field-specific errors into one readable string
        String errorMsg = errors.entries
            .map((e) => "${e.key}: ${(e.value as List).join(', ')}")
            .join('\n');

        Get.snackbar(
          "Validation Error",
          errorMsg,
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          duration: const Duration(seconds: 5),
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        // Fallback generic error
        Get.snackbar(
          "Error",
          message.isNotEmpty ? message : "Failed to submit branch details.",
          backgroundColor: Colors.red.shade600,
          colorText: Colors.white,
          duration: const Duration(seconds: 5),
          snackPosition: SnackPosition.BOTTOM,
        );
      }

    } catch (e, stacktrace) {
      debugPrint("❌ Error submitting branch: $e");
      debugPrint(stacktrace.toString());
      Get.snackbar(
        "Error",
        "Failed to submit branch details.\nError: ${e.toString()}",
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        duration: const Duration(seconds: 5),
      );
    }
  }

  // ----------------- Dispose Controllers -----------------
  @override
  void onClose() {
    locationController.dispose();
    websiteController.dispose();
    contactPersonController.dispose();
    emailController.dispose();
    mobileController.dispose();
    addressController.dispose();
    pincodeController.dispose();
    super.onClose();
  }
}
