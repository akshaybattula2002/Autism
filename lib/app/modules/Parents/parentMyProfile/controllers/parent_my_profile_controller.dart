import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api_helper/response/exception.dart';
import '../../../../data/ProfileSave/profileDetail_service.dart';

class ParentMyProfileController extends GetxController {
  var isLoading = false.obs;
  var profileData = <String, dynamic>{}.obs;

  final ProfileDetailsService _service = ProfileDetailsService();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  void fetchProfile() async {
    try {
      isLoading(true);
      final result = await _service.fetchProfileDetails();

      if (result.containsKey("lists") && result["lists"].isNotEmpty) {
        final data = result["lists"][0];
        profileData.value = {
          "id": data["id"] ?? "-", // New
          "parent_name": data["name"] ?? "-",
          "email": data["email"] ?? "-",
          "phone": data["phone"] ?? "-",
          "address": data["address"] ?? "-",
          "city": data["city"] ?? "-",
          "state": data["state"] ?? "-",
          "pin": data["pincode"] ?? "-",
          "gender": data["gender"] ?? "-",
          "profession": data["profession"] ?? "-",
          "aadhar_path": data["aadhar_card"] ?? "-", // New
        };
      } else {
        profileData.value = {};
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: const Color(0xFFD32F2F),
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }
}
