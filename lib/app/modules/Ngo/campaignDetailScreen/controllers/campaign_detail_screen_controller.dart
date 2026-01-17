import 'dart:convert';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../data/campaign/campaignList_service.dart';
import '../../../../model/camapaign_model.dart';

class CampaignDetailScreenController extends GetxController {
  var campaign = Rx<Campaign?>(null);  // Use Rx to store the campaign data
  var userId = ''.obs;  // Variable to store the user ID

  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  final CampaignListService _campaignService = CampaignListService();  // Create an instance of CampaignListService

  @override
  void onInit() {
    super.onInit();
    // Retrieve arguments from navigation

    _getUserIdFromSecureStorage();

    final args = Get.arguments;
    if (args != null && args.containsKey('id')) {
      int campaignId = args['id'];
      fetchCampaignDetails(campaignId);  // Fetch the campaign details from API
    }
    _getUserIdFromSecureStorage();
  }

  // Method to fetch campaign details from API
  Future<void> fetchCampaignDetails(int campaignId) async {
    try {
      final response = await _campaignService.fetchCampaignList({
        'id': campaignId,
        'user_id' : userId.value,
      });

      // Assuming only one campaign is fetched, set it to the controller
      if (response.isNotEmpty) {
        campaign.value = response.first;  // Set the first campaign (or modify as needed)
      }
    } catch (e) {
      print("Error fetching campaign details: $e");
    }
  }

  // Method to get the user ID from Secure Storage
  Future<void> _getUserIdFromSecureStorage() async {
    try {
      final userIdFromStorage = await _secureStorage.read(key: 'user_id');  // Replace with actual key
      if (userIdFromStorage != null) {
        userId.value = userIdFromStorage;
      } else {
        print("No user ID found in secure storage.");
      }
    } catch (e) {
      print("Error fetching user ID from secure storage: $e");
    }
  }


}
