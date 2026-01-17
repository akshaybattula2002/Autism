import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../../data/ProfileSave/profileDetail_service.dart';
import '../../../../data/parentDetails/socailMediaSave_service.dart';

class SocialMediaController extends GetxController {
  final formKey = GlobalKey<FormState>();

  /// Text Editing Controllers
  final instagramCtrl = TextEditingController();
  final facebookCtrl = TextEditingController();
  final linkedinCtrl = TextEditingController();
  final twitterCtrl = TextEditingController();

  var isLoading = false.obs;
  var isSubmitting = false.obs;

  /// ID of the NGO/profile to send in update API
  String profileId = "";

  final ProfileDetailsService _profileDetailsService = ProfileDetailsService();
  final UpdateSocialMediaService _updateService = UpdateSocialMediaService();

  @override
  void onInit() {
    super.onInit();
    fetchSocialMediaData();
  }

  /// Fetch social media data from API
  Future<void> fetchSocialMediaData() async {
    try {
      isLoading.value = true;

      final data = await _profileDetailsService.fetchProfileDetails();

      if (data["lists"] != null && data["lists"].isNotEmpty) {
        final profile = data["lists"][0];

        profileId = profile["id"].toString();

        instagramCtrl.text = profile["instagram"] ?? "";
        facebookCtrl.text = profile["facebook"] ?? "";
        twitterCtrl.text = profile["twitter"] ?? "";
        linkedinCtrl.text = profile["linkedin"] ?? "";
      }
    } catch (e) {
      print("Error fetching profile: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// Submit updated social media links
  Future<void> submitSocialMedia() async {
    try {
      isSubmitting.value = true;

      final response = await _updateService.updateSocialLinks(
        id: profileId,
        instagram: instagramCtrl.text.trim(),
        facebook: facebookCtrl.text.trim(),
        twitter: twitterCtrl.text.trim(),
        linkedin: linkedinCtrl.text.trim(),
      );

      Get.snackbar(
        "Success",
        response["message"] ?? "Social media updated",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    instagramCtrl.dispose();
    facebookCtrl.dispose();
    twitterCtrl.dispose();
    linkedinCtrl.dispose();
    super.onClose();
  }
}
