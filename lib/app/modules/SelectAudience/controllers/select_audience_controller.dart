import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/Contact/contactList_service.dart';
import '../../../data/Contact/fetchProfession_service.dart';
import '../../../data/campaign/campaignSave_service.dart';

class SelectAudienceController extends GetxController {
  // Social platform selections
  RxBool isFacebookSelected = false.obs;
  RxBool isInstagramSelected = false.obs;
  RxBool isLinkedinSelected = false.obs;
  RxBool isTwitterSelected = false.obs;

  // Email filters
  RxString selectedEmailGender = ''.obs;
  RxString selectedEmailProfession = ''.obs;

  // WhatsApp filters
  RxString selectedWhatsappGender = ''.obs;
  RxString selectedWhatsappProfession = ''.obs;

  // Contact counts
  RxList<String> availableEmailContacts = <String>[].obs;
  RxList<String> availableWhatsappContacts = <String>[].obs;

  // Media
  RxList<File> campaignMediaFiles = <File>[].obs;
  RxString campaignMediaType = ''.obs;

  // Loading states
  RxBool isLoadingEmail = false.obs;
  RxBool isLoadingWhatsapp = false.obs;

  // Filter options
  List<String> genders = ['Male', 'Female', 'Other', 'All'];
  RxList<String> professions = <String>[].obs;

  final ProfessionService _professionService = ProfessionService();
  final ContactListService _contactService = ContactListService();
  final SaveCampaignApiService _campaignService = SaveCampaignApiService();

  // Campaign data
  RxString campaignTitle = ''.obs;
  RxString campaignDescription = ''.obs;

  // Tabs (0: Social, 1: Email, 2: WhatsApp)
  RxInt activeTabIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProfessionsFromApi();
    _loadArguments();
    ever(activeTabIndex, (_) => logCurrentTab());
  }

  void _loadArguments() {
    final args = Get.arguments ?? {};
    campaignTitle.value = args['title'] ?? '';
    campaignDescription.value = args['description'] ?? '';
    campaignMediaFiles.value = (args['media'] as List<dynamic>).cast<File>();
    campaignMediaType.value = args['mediaType'] ?? '';
  }

  void fetchProfessionsFromApi() async {
    try {
      final fetched = await _professionService.fetchProfessions();
      professions.value = ['All', ...fetched];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load professions');
    }
  }

  // Fetch Email Contacts
  void searchEmailContacts() async {
    isLoadingEmail.value = true;
    try {
      final gender = selectedEmailGender.value == 'All' ? null : selectedEmailGender.value;
      final profession = selectedEmailProfession.value == 'All' ? null : selectedEmailProfession.value;

      final contacts = await _contactService.fetchFilteredContacts(
        gender: gender,
        profession: profession,
        type: 'email',
      );

      availableEmailContacts.value =
          contacts.map((c) => c.email ?? '').where((e) => e.isNotEmpty).toList();

    } catch (e) {
      Get.snackbar("Error", "Failed to fetch email contacts");
    } finally {
      isLoadingEmail.value = false;
    }
  }

  // Fetch WhatsApp Contacts
  void searchWhatsappContacts() async {
    isLoadingWhatsapp.value = true;
    try {
      final gender = selectedWhatsappGender.value == 'All' ? null : selectedWhatsappGender.value;
      final profession = selectedWhatsappProfession.value == 'All' ? null : selectedWhatsappProfession.value;

      final contacts = await _contactService.fetchFilteredContacts(
        gender: gender,
        profession: profession,
        type: 'whatsapp',
      );

      availableWhatsappContacts.value =
          contacts.map((c) => c.phone ?? '').where((n) => n.isNotEmpty).toList();

    } catch (e) {
      Get.snackbar("Error", "Failed to fetch WhatsApp contacts");
    } finally {
      isLoadingWhatsapp.value = false;
    }
  }

  // Debug log
  void logCurrentTab() {
    final names = ["Social Media", "Email", "WhatsApp"];
    print("=====================================");
    print(" Active Tab: ${names[activeTabIndex.value]} ");
    print("=====================================");
  }

  // SUBMIT ACTION
  void submitSelection() async {
    try {
      final int campaignTypeId = activeTabIndex.value + 1;
      File? mediaFile = campaignMediaFiles.isNotEmpty ? campaignMediaFiles.first : null;
      String? mediaType = campaignMediaType.value.isNotEmpty ? campaignMediaType.value : null;

      Map<String, dynamic> apiResponse = {};

      print("\n=====================================================");
      print("📤 SUBMITTING CAMPAIGN");
      print("Tab Index: ${activeTabIndex.value}");
      print("Campaign Type ID: $campaignTypeId");
      print("Title: ${campaignTitle.value}");
      print("Description: ${campaignDescription.value}");
      print("Media File: ${mediaFile?.path}");
      print("Media Type: $mediaType");
      print("=====================================================\n");

      // SOCIAL MEDIA
      if (activeTabIndex.value == 0) {
        if (!isFacebookSelected.value &&
            !isInstagramSelected.value &&
            !isLinkedinSelected.value &&
            !isTwitterSelected.value) {
          Get.snackbar("Error", "Please select at least one social media platform.");
          return;
        }

        print("▶ SOCIAL MEDIA DATA SENDING:");
        print("facebook: ${isFacebookSelected.value}");
        print("instagram: ${isInstagramSelected.value}");
        print("linkedin: ${isLinkedinSelected.value}");
        print("twitter: ${isTwitterSelected.value}");

        apiResponse = await _campaignService.saveSocialMediaCampaign(
          campaignTitle: campaignTitle.value,
          campaignTypeId: campaignTypeId,
          text: campaignDescription.value,
          facebook: isFacebookSelected.value ? "facebook" : null,
          instagram: isInstagramSelected.value ? "instagram" : null,
          linkedin: isLinkedinSelected.value ? "linkedin" : null,
          twitter: isTwitterSelected.value ? "twitter" : null,
          mediaFile: mediaFile,
          mediaType: mediaType,
        );
      }

      // EMAIL
      else if (activeTabIndex.value == 1) {
        if (availableEmailContacts.isEmpty) {
          Get.snackbar("Error", "No email contacts available. Please add contacts.");
          return;
        }

        print("▶ EMAIL DATA SENDING:");
        print("email_gender: ${selectedEmailGender.value}");
        print("email_profession: ${selectedEmailProfession.value}");
        print("email_count: ${availableEmailContacts.length}");

        apiResponse = await _campaignService.saveEmailCampaign(
          campaignTitle: campaignTitle.value,
          campaignTypeId: campaignTypeId,
          text: campaignDescription.value,
          emailGender:
          selectedEmailGender.value != 'All' ? selectedEmailGender.value : null,
          emailProfession:
          selectedEmailProfession.value != 'All' ? selectedEmailProfession.value : null,
          mediaFile: mediaFile,
          mediaType: mediaType,
        );
      }

      // WHATSAPP
      else if (activeTabIndex.value == 2) {
        if (availableWhatsappContacts.isEmpty) {
          Get.snackbar("Error", "No WhatsApp contacts available. Please add contacts.");
          return;
        }

        print("▶ WHATSAPP DATA SENDING:");
        print("whatsapp_gender: ${selectedWhatsappGender.value}");
        print("whatsapp_profession: ${selectedWhatsappProfession.value}");
        print("whatsapp_count: ${availableWhatsappContacts.length}");

        apiResponse = await _campaignService.saveWhatsAppCampaign(
          campaignTitle: campaignTitle.value,
          campaignTypeId: campaignTypeId,
          text: campaignDescription.value,
          whatsappGender:
          selectedWhatsappGender.value != 'All' ? selectedWhatsappGender.value : null,
          whatsappProfession:
          selectedWhatsappProfession.value != 'All' ? selectedWhatsappProfession.value : null,
          mediaFile: mediaFile,
          mediaType: mediaType,
        );
      }

      print("\n========= API RESPONSE RECEIVED =========");
      print(apiResponse);
      print("=========================================\n");

      if (apiResponse['status'] == 'success') {
        Get.back();
        Get.back();
        Get.snackbar("Success", "Campaign submitted successfully!",
            backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar("Error", apiResponse['message'] ?? "Unknown error");
      }
    } catch (e) {
      print("❌ ERROR WHILE SENDING CAMPAIGN: $e");
      Get.snackbar("Error", "Failed to submit campaign");
    }
  }

  String _getActiveTabName() {
    return ["Social Media", "Email", "WhatsApp"][activeTabIndex.value];
  }
}
