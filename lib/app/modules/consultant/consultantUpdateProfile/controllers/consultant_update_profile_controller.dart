import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';

class ConsultantUpdateProfileController extends GetxController {
  final formKey = GlobalKey<FormState>();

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

  var mapFetched = false.obs;
  var fetchedLocation = "".obs;

  @override
  void onInit() {
    super.onInit();
    // _loadExistingProfile();
  }

  // void _loadExistingProfile() {
  //   // Pre-fill fields with saved data (replace with API/local storage)
  //   nameController.text = "John Doe";
  //   emailController.text = "johndoe@example.com";
  //   phoneController.text = "1234567890";
  //   addressController.text = "123 Street, City";
  //   pinController.text = "123456";
  //   countryController.text = "Country";
  //   stateController.text = "State";
  //   cityController.text = "City";
  //   websiteController.text = "https://example.com";
  //   descriptionController.text = "Experienced consultant";
  //
  //   fetchedLocation.value = "Lat: 12.34, Long: 56.78";
  //   mapFetched.value = true;
  // }

  Future<void> fetchLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar("Error", "Location services are disabled");
        return;
      }

      LocationPermission permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
        Get.snackbar("Error", "Location permission denied");
        return;
      }

      Position pos = await Geolocator.getCurrentPosition();
      fetchedLocation.value = "Lat: ${pos.latitude}, Long: ${pos.longitude}";
      mapFetched.value = true;
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch location");
    }
  }

  void updateProfile() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    isLoading.value = true;

    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar(
        "Success",
        "Profile updated successfully!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );

      // Optionally navigate back or refresh profile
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
