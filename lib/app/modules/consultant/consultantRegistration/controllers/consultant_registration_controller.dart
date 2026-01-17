import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';

import '../../consultantDashboard/views/consultant_dashboard_view.dart';

class ConsultantRegistrationController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Loading
  var isLoading = false.obs;

  // Text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final pinController = TextEditingController();
  final countryController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();
  final websiteController = TextEditingController();
  final descriptionController = TextEditingController();

  // Location
  var mapFetched = false.obs;
  var fetchedLocation = "".obs;

  // Fetch current location
  Future<void> fetchLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar("Error", "Location services are disabled");
        return;
      }

      LocationPermission permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        Get.snackbar("Error", "Location permission denied");
        return;
      }

      Position pos = await Geolocator.getCurrentPosition();
      fetchedLocation.value =
      "Lat: ${pos.latitude}, Long: ${pos.longitude}";
      mapFetched.value = true;
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch location");
    }
  }

  // Submit form
  void submitForm() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    isLoading.value = true;

    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;

      Get.snackbar(
        "Success",
        "Consultant details submitted successfully!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );

      // 🔥 Navigate to dashboard
      Get.off(() => ConsultantDashboardView());
    });
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    pinController.dispose();
    countryController.dispose();
    stateController.dispose();
    cityController.dispose();
    websiteController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
