import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditBranchDetailsController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Branch form controllers
  final locationController = TextEditingController(text: "Bangalore");
  final websiteController = TextEditingController(text: "https://mybranch.com");
  final contactPersonController = TextEditingController(text: "John Doe");
  final emailController = TextEditingController(text: "branch@email.com");
  final mobileController = TextEditingController(text: "9876543210");
  final addressController = TextEditingController(text: "123, MG Road, Bangalore");
  final pincodeController = TextEditingController(text: "560001");

  // Dropdowns
  var selectedCountry = 'India'.obs;
  var selectedState = 'Maharashtra'.obs;

  // Location
  var locationFetched = true.obs;
  var fetchedLocation = "12.9716° N, 77.5946° E (Bangalore)".obs;

  // Social verification flags
  var isInstagramVerified = true.obs;
  var isFacebookVerified = false.obs;
  var isLinkedinVerified = false.obs;
  var isTwitterVerified = true.obs;

  List<String> countries = ['India', 'USA', 'UK'];
  List<String> states = ['Maharashtra', 'Delhi', 'Texas', 'London'];

  void fetchLocation() {
    locationFetched.value = true;
    fetchedLocation.value = "12.9716° N, 77.5946° E (Bangalore)";
  }

  void submitForm() {
    if (formKey.currentState!.validate()) {
      Get.snackbar("Success", "Branch details updated successfully!",
          backgroundColor: Colors.green.shade600, colorText: Colors.white);
    }
  }
}
