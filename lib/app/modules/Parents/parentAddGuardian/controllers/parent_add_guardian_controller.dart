import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:quickalert/quickalert.dart';

import '../../../../data/ProfileSave/emailPhoneVerify_service.dart';
import '../../../../data/guardian/guardianSave_service.dart';
import '../../../../model/guardianList_model.dart';

class ParentAddGuardianController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final ProfilePhoneOrEmailVerifyService _verifyService =
  ProfilePhoneOrEmailVerifyService();
  final GuardianSaveService _guardianSaveService = GuardianSaveService();
  final _storage = const FlutterSecureStorage();

  // ---------------- FORM CONTROLLERS ----------------
  final parentNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final countryController = TextEditingController();
  final pinController = TextEditingController();
  final genderController = TextEditingController();
  final professionController = TextEditingController();

  // ---------------- REACTIVE VARIABLES ----------------
  var isEmailVerified = false.obs;
  var isMobileVerified = false.obs;
  var isLoading = false.obs;
  var guardianData = <String, dynamic>{}.obs;
  var selectedAadhar = Rxn<File>();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args != null && args['guardianData'] != null) {
      guardianData.value = Map<String, dynamic>.from(args['guardianData']);
      _populateFields(guardianData);
    }
  }

  void _populateFields(RxMap data) {
    parentNameController.text = data['user_name'] ?? "";
    emailController.text = data['email'] ?? "";
    phoneController.text = data['phone']?.toString() ?? "";
    addressController.text = data['address'] ?? "";
    cityController.text = data['city'] ?? "";
    stateController.text = data['state'] ?? "";
    countryController.text = data['country'] ?? "";
    pinController.text = data['pincode']?.toString() ?? "";
    genderController.text = data['gender'] ?? "";
    professionController.text = data['profession'] ?? "";

    isEmailVerified.value = true;
    isMobileVerified.value = true;
  }

  // ---------------- OTP VERIFICATION ----------------
  Future<void> verifyEmail() async {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      Get.snackbar("Error", "Please enter an email");
      return;
    }
    isLoading.value = true;
    try {
      final response = await _verifyService.sendOtp(emailMobile: email);

      if (response['status'] == "unique") {
        final otp = await _showOtpDialog(
          title: "Verify Email",
          message: "Enter OTP sent to $email",
        );
        if (otp == null) return;

        final verifyResponse =
        await _verifyService.verifyOtp(emailMobile: email, otp: otp);

        if (verifyResponse['status'] == "success") {
          isEmailVerified.value = true;
          await _storage.write(key: 'guardian_email', value: email);
          QuickAlert.show(
            context: Get.context!,
            type: QuickAlertType.success,
            title: "Email Verified!",
            text: "Email verification successful.",
          );
        } else {
          Get.snackbar("Error", verifyResponse['message'] ?? "Invalid OTP");
        }
      } else {
        Get.snackbar("Error", response['message'] ?? "Failed to send OTP");
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyMobile() async {
    final phone = phoneController.text.trim();
    if (phone.isEmpty) {
      Get.snackbar("Error", "Please enter a phone number");
      return;
    }
    isLoading.value = true;
    try {
      final response = await _verifyService.sendOtp(emailMobile: phone);

      if (response['status'] == "unique") {
        final otp = await _showOtpDialog(
          title: "Verify Phone",
          message: "Enter OTP sent to $phone",
        );
        if (otp == null) return;

        final verifyResponse =
        await _verifyService.verifyOtp(emailMobile: phone, otp: otp);

        if (verifyResponse['status'] == "success") {
          isMobileVerified.value = true;
          await _storage.write(key: 'guardian_phone', value: phone);
          QuickAlert.show(
            context: Get.context!,
            type: QuickAlertType.success,
            title: "Phone Verified!",
            text: "Phone verification successful.",
          );
        } else {
          Get.snackbar("Error", verifyResponse['message'] ?? "Invalid OTP");
        }
      } else {
        Get.snackbar("Error", response['message'] ?? "Failed to send OTP");
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> _showOtpDialog({
    required String title,
    required String message,
  }) async {
    final otpController = TextEditingController();
    String? otpValue;

    await QuickAlert.show(
      context: Get.context!,
      type: QuickAlertType.custom,
      title: title,
      text: message,
      confirmBtnText: "Verify",
      cancelBtnText: "Cancel",
      showCancelBtn: true,
      widget: TextField(
        controller: otpController,
        decoration: const InputDecoration(
          labelText: "Enter OTP",
        ),
        keyboardType: TextInputType.number,
      ),
      onConfirmBtnTap: () {
        if (otpController.text.trim().isEmpty) {
          Get.snackbar("Error", "OTP cannot be empty");
          return;
        }
        otpValue = otpController.text.trim();
        Get.back();
      },
      onCancelBtnTap: () => Get.back(),
    );

    return otpValue;
  }

  // ---------------- PICK AADHAR IMAGE ----------------
  Future<void> pickAadharImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      selectedAadhar.value = File(picked.path);
      Get.snackbar("Success", "Aadhaar selected successfully!",
          backgroundColor: Colors.green, colorText: Colors.white);
    }
  }

  // ---------------- SUBMIT FORM TO API ----------------
  Future<void> submitForm() async {
    if (!formKey.currentState!.validate()) {
      Get.snackbar("Error", "Please fill all fields correctly",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }

    if (!isEmailVerified.value || !isMobileVerified.value) {
      Get.snackbar("Error", "Verify Email & Phone before submitting");
      return;
    }

    isLoading.value = true;

    try {
      final formData = <String, dynamic>{
        "user_name": parentNameController.text.trim(),
        "email": emailController.text.trim(),
        "phone": phoneController.text.trim(),
        "address": addressController.text.trim(),
        "city": cityController.text.trim(),
        "state": stateController.text.trim(),
        "country": countryController.text.trim(),
        "pincode": pinController.text.trim(), // <-- Send as string
        "gender": genderController.text.trim(),
        "profession": professionController.text.trim(),
      };

      // Add ID if updating existing guardian
      if (guardianData['id'] != null) {
        formData["id"] = guardianData['id'];
      }

      // Call GuardianSaveService
      // After calling saveGuardian
      Guardian guardian = await _guardianSaveService.saveGuardian(
        formData,
        selectedAadhar.value,
      );

// Show success snackbar
      Get.snackbar(
        "Success",
        guardianData.isNotEmpty
            ? "Guardian updated successfully!"
            : "Guardian added successfully!",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );

// Close the screen and return true to indicate success
      Get.back(result: true);

    } catch (e) {
      Get.snackbar("Error", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    parentNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    cityController.dispose();
    stateController.dispose();
    countryController.dispose();
    pinController.dispose();
    genderController.dispose();
    professionController.dispose();
    super.onClose();
  }
}
