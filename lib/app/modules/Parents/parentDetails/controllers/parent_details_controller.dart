import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:quickalert/quickalert.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../data/ProfileSave/emailPhoneVerify_service.dart';
import '../../../../data/parentDetails/parentSave_service.dart';
import '../../../../routes/app_pages.dart';

class ParentDetailsController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Text Controllers
  final nameController = TextEditingController();
  final genderController = TextEditingController();
  final professionController = TextEditingController();
  final addressController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();
  final pinController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  // Observables
  var isLoading = false.obs;
  var selectedImage = Rxn<File>();

  var isEmailVerified = false.obs;
  var isPhoneVerified = false.obs;

  var isEmailLoading = false.obs;
  var isPhoneLoading = false.obs;
  var selectedGender = ''.obs;

  // Secure storage
  final _storage = const FlutterSecureStorage();

  // API Services
  final ProfilePhoneOrEmailVerifyService _verifyService =
  ProfilePhoneOrEmailVerifyService();
  final ParentDetailsService _parentService = ParentDetailsService();

  // -------------------------------------------------------
  // ✔ INIT: Load email/phone from storage if exists
  // -------------------------------------------------------
  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final storedEmail = await _storage.read(key: 'email') ?? '';
    final storedPhone = await _storage.read(key: 'phone') ?? '';

    if (storedEmail.isNotEmpty) {
      emailController.text = storedEmail;
      isEmailVerified.value = true;
    }

    if (storedPhone.isNotEmpty) {
      phoneController.text = storedPhone;
      isPhoneVerified.value = true;
    }
  }

  // -------------------------------------------------------
  // ✔ IMAGE PICKER
  // -------------------------------------------------------
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 60, // compress to 60%
    );
    if (picked != null) {
      selectedImage.value = File(picked.path);
      Get.snackbar("Success", "Image selected successfully!");
    }
  }


  // -------------------------------------------------------
  // ✔ QUICKALERT OTP POPUP
  // -------------------------------------------------------
  Future<String?> showOtpQuickAlert({
    required String title,
    required String label,
  }) async {
    final otpController = TextEditingController();
    String? enteredOtp;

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
        if (otpController.text.trim().isEmpty) {
          Get.snackbar(
            "Error",
            "Please enter OTP",
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return;
        }
        enteredOtp = otpController.text.trim();
        Get.back(); // Close the QuickAlert
      },
      onCancelBtnTap: () => Get.back(),
    );

    return enteredOtp;
  }

  // -------------------------------------------------------
  // ✔ VERIFY EMAIL
  // -------------------------------------------------------
  Future<void> verifyEmail() async {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      Get.snackbar("Error", "Please enter an email");
      return;
    }

    try {
      isEmailLoading.value = true;

      // Send OTP
      final response = await _verifyService.sendOtp(emailMobile: email);

      if (response['status'] == "unique") {
        final otp = await showOtpQuickAlert(
          title: "Verify Email OTP",
          label: "Enter OTP sent to $email",
        );

        if (otp == null) return;

        final verifyResponse =
        await _verifyService.verifyOtp(emailMobile: email, otp: otp);

        if (verifyResponse['status'] == "success") {
          isEmailVerified.value = true;
          await _storage.write(key: 'email', value: email);

          await QuickAlert.show(
            context: Get.context!,
            type: QuickAlertType.success,
            title: "Email Verified!",
            text: "Your email $email has been successfully verified.",
            confirmBtnText: "OK",
          );
        } else {
          Get.snackbar(
            "Error",
            verifyResponse['message'] ?? "Invalid OTP. Try again.",
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } else {
        Get.snackbar("Error", response['message'] ?? "Failed to send OTP");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isEmailLoading.value = false;
    }
  }

  // -------------------------------------------------------
  // ✔ VERIFY PHONE
  // -------------------------------------------------------
  Future<void> verifyPhone() async {
    final phone = phoneController.text.trim();
    if (phone.isEmpty) {
      Get.snackbar("Error", "Please enter a phone number");
      return;
    }

    try {
      isPhoneLoading.value = true;
      final response = await _verifyService.sendOtp(emailMobile: phone);

      if (response['status'] == "unique") {
        final otp = await showOtpQuickAlert(
          title: "Verify Phone OTP",
          label: "Enter OTP sent to $phone",
        );
        if (otp == null) return;

        final verifyResponse =
        await _verifyService.verifyOtp(emailMobile: phone, otp: otp);

        if (verifyResponse['status'] == "success") {
          isPhoneVerified.value = true;
          await _storage.write(key: 'phone', value: phone);

          await QuickAlert.show(
            context: Get.context!,
            type: QuickAlertType.success,
            title: "Phone Verified!",
            text: "Your phone number $phone has been successfully verified.",
            confirmBtnText: "OK",
          );
        } else {
          Get.snackbar(
            "Error",
            verifyResponse['message'] ?? "Invalid OTP. Try again.",
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } else {
        Get.snackbar("Error", response['message'] ?? "Failed to send OTP");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isPhoneLoading.value = false;
    }
  }

  // -------------------------------------------------------
  // ✔ SUBMIT FORM
  // -------------------------------------------------------
  Future<void> submitForm() async {
    // 1️⃣ Validate form first
    if (formKey.currentState == null || !formKey.currentState!.validate()) {
      Get.snackbar(
        "Error",
        "Please fill all required fields correctly",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // 2️⃣ Check email & phone verification
    if (!isEmailVerified.value) {
      Get.snackbar(
        "Verification Required",
        "Please verify your email before submitting.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    if (!isPhoneVerified.value) {
      Get.snackbar(
        "Verification Required",
        "Please verify your phone number before submitting.",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }
    // 3️⃣ Check if Aadhar image is selected
    if (selectedImage.value == null) {
      Get.snackbar(
        "Aadhar Required",
        "Please select your Aadhar image before submitting.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }


    // 3️⃣ Show loading
    isLoading.value = true;

    try {
      final response = await _parentService.saveParentDetails(
        name: nameController.text.trim(),
        gender: selectedGender.value.trim(), // <-- updated
        profession: professionController.text.trim(),
        address: addressController.text.trim(),
        state: stateController.text.trim(),
        city: cityController.text.trim(),
        pincode: pinController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        aadharFilePath: selectedImage.value?.path,
      );

      // ✅ Only proceed if API call is successful
      if (response['status'] == "success") {
        // Save user_type_id and parent_name securely
        await _storage.write(key: 'user_type_id', value: '2');
        await _storage.write(key: 'parent_name', value: nameController.text.trim());

        // Show success message
        Get.snackbar(
          "Success",
          "Parent details saved successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // Navigate to dashboard
        Get.offNamed(Routes.PARENT_DASHBOARD);
      } else {
        // API returned failure, show message
        Get.snackbar(
          "Error",
          response['message'] ?? "Failed to save parent details",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // Exception occurred
      Get.snackbar(
        "Error",
        "An error occurred: ${e.toString()}",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      // Stop loading in all cases
      isLoading.value = false;
    }
  }

  // -------------------------------------------------------
  // ✔ CLEAR FORM DATA
  // -------------------------------------------------------
  void clearForm() {
    nameController.clear();
    genderController.clear();
    professionController.clear();
    addressController.clear();
    stateController.clear();
    cityController.clear();
    pinController.clear();
    emailController.clear();
    phoneController.clear();

    selectedImage.value = null;
    isEmailVerified.value = false;
    isPhoneVerified.value = false;
  }

  @override
  void onClose() {
    nameController.dispose();
    genderController.dispose();
    professionController.dispose();
    addressController.dispose();
    stateController.dispose();
    cityController.dispose();
    pinController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
