import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../routes/app_pages.dart';

class UpdateProfileController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Text Controllers
  final nameController = TextEditingController();
  final panController = TextEditingController();
  final gstController = TextEditingController();
  final employeesController = TextEditingController();
  final branchesController = TextEditingController();
  final addressController = TextEditingController();
  final mapController = TextEditingController();
  final pinController = TextEditingController();
  final websiteController = TextEditingController();
  final adminNameController = TextEditingController();

  // Dropdowns
  var registeredAs = ''.obs;
  var country = ''.obs;
  var state = ''.obs;
  var city = ''.obs;
  var organizationType = ''.obs;

  // Dropdown options
  final registeredAsOptions = ['Domestic', 'International'];
  final countryOptions = ['India', 'USA', 'UK'];
  final stateOptions = ['Maharashtra', 'Karnataka', 'Delhi'];
  final cityOptions = ['Mumbai', 'Bangalore', 'Delhi'];
  final organizationTypeOptions = ['NGO', 'NPO'];

  // Image
  var selectedImage = Rx<File?>(null);

  // Google Map location
  var mapFetched = false.obs;
  var fetchedMapLocation = ''.obs;

  // --- Image Picker ---
  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      final File file = File(image.path);
      final int fileSize = await file.length();

      if (fileSize > 10 * 1024 * 1024) {
        Get.snackbar(
          "Error",
          "Please upload an image smaller than 10 MB.",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      } else {
        selectedImage.value = file;
        Get.snackbar(
          "Success",
          "Logo uploaded successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }
    }
  }

  // --- Fetch Google Map location ---
  void fetchMapLocation() {
    // In production: integrate with Google Maps API or location picker
    fetchedMapLocation.value = "123 Main Street, City"; // dummy for now
    mapFetched.value = true;

    Get.snackbar(
      "Location Fetched",
      "Google Map location fetched successfully!",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  // --- Submit Form ---
  void submitForm() {
    if (formKey.currentState!.validate()) {
      Get.snackbar(
        "Profile Updated",
        "Your NGO profile details have been updated successfully.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue.shade50,
        colorText: Colors.black,
      );

      Future.delayed(const Duration(seconds: 1), () {
        Get.offNamed(Routes.PROFILE);
      });
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    panController.dispose();
    gstController.dispose();
    employeesController.dispose();
    branchesController.dispose();
    addressController.dispose();
    mapController.dispose();
    pinController.dispose();
    websiteController.dispose();
    adminNameController.dispose();
    super.onClose();
  }
}
