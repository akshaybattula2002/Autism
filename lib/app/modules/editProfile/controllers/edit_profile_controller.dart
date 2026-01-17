import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../data/parentDetails/parentSave_service.dart';

class EditProfileController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Text controllers
  final nameController = TextEditingController();
  final professionController = TextEditingController();
  final addressController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();
  final pinController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  var selectedGender = ''.obs;
  var selectedImage = Rxn<File>();
  var existingAadharName = "".obs;

  var isLoading = false.obs;
  final storage = const FlutterSecureStorage();

  final ParentDetailsService _service = ParentDetailsService();

  @override
  void onInit() {
    super.onInit();
    loadExistingData();
  }

  Future<void> loadExistingData() async {
    // Receive arguments from previous screen
    final args = Get.arguments as Map<String, dynamic>?;

    if (args != null) {
      // Populate text controllers
      nameController.text = args["name"] ?? "";
      emailController.text = args["email"] ?? "";
      phoneController.text = args["phone"] ?? "";
      professionController.text = args["profession"] ?? "";
      addressController.text = args["address"] ?? "";
      stateController.text = args["state"] ?? "";
      cityController.text = args["city"] ?? "";
      pinController.text = args["pin"] ?? "";

      // Populate gender dropdown
      selectedGender.value = args["gender"] ?? "";

      // Load existing Aadhar file name (optional)
      existingAadharName.value = args["aadhar_path"]?.split("/")?.last ?? "";

      // Save ID for update
      _id = args["id"] ?? "";
    }
  }

// Add a field to store the ID
  String _id = "";


  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      selectedImage.value = File(picked.path);
    }
  }

  Future<void> updateProfile() async {
    isLoading.value = true;

    try {
      final res = await _service.saveParentDetails(
        id: _id, // send the ID to update
        name: nameController.text.trim(),
        gender: selectedGender.value,
        profession: professionController.text.trim(),
        address: addressController.text.trim(),
        state: stateController.text.trim(),
        city: cityController.text.trim(),
        pincode: pinController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        aadharFilePath: selectedImage.value?.path,
      );

      if (res['status'] == "success") {
        Get.snackbar(
          "Success",
          "Profile Updated Successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Error",
          res['message'] ?? "Update failed",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }
}
