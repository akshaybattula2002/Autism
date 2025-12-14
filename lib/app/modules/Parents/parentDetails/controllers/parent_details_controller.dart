import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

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

  // ---------- Pick Image ----------
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      selectedImage.value = File(picked.path);
      Get.snackbar("Success", "Image selected successfully!");
    }
  }

  // ---------- Verify Email (Mock) ----------
  void verifyEmail() {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      Get.snackbar("Error", "Please enter an email");
      return;
    }
    isEmailVerified.value = true;
    Get.snackbar("Email Verified", "Email verified successfully!",
        backgroundColor: Colors.green, colorText: Colors.white);
  }

  // ---------- Verify Phone (Mock) ----------
  void verifyPhone() {
    final phone = phoneController.text.trim();
    if (phone.isEmpty) {
      Get.snackbar("Error", "Please enter a phone number");
      return;
    }
    isPhoneVerified.value = true;
    Get.snackbar("Phone Verified", "Phone verified successfully!",
        backgroundColor: Colors.green, colorText: Colors.white);
  }

  // ---------- Submit Form (No Validation) ----------
  void submitForm() {
    isLoading.value = true;

    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;

      Get.snackbar("Success", "Parent details saved successfully!",
          backgroundColor: Colors.green, colorText: Colors.white);

      // ✅ Navigate to the Parent Dashboard after success
      Get.offNamed(Routes.PARENT_DASHBOARD);
    });
  }

  // ---------- Clear Form ----------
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
    isEmailVerified.value = false;
    isPhoneVerified.value = false;
    selectedImage.value = null;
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
