import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import '../../../../data/campaign/campaignList_service.dart';
import '../../../../model/camapaign_model.dart';

class CampaignController extends GetxController {
  /// Reactive list of campaigns
  var campaigns = <Campaign>[].obs; // List of Campaign objects

  final CampaignListService _campaignListService = CampaignListService();
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage(); // Secure storage instance


  @override
  void onInit() {
    super.onInit();
    fetchCampaignList(); // Fetch the campaign list when the controller is initialized
  }

  /// Fetch the campaign list from the API
  Future<void> fetchCampaignList() async {
    try {
      // Retrieve userId from secure storage
      String? userId = await _secureStorage.read(key: 'user_id');

      if (userId == null) {
        print('User ID not found in secure storage');
        Get.snackbar('Error', 'User not logged in', snackPosition: SnackPosition.BOTTOM);
        return;
      }
      // Fetch the list of campaigns from the API (replace with actual parameters if needed)
      final response = await _campaignListService.fetchCampaignList({'user_id': userId});

      // Print the response for debugging
      print("=== API Response ===");
      print(response); // Print the actual response object
      print("====================");

      // Update the reactive list with the fetched campaigns
      campaigns.value = response; // Update the campaigns list

      // Optionally, print out each campaign
      print("Fetched ${campaigns.length} campaigns:");
      for (var campaign in campaigns) {
        print("Campaign ID: ${campaign.id}, Title: ${campaign.title}, Status: ${campaign.status}");
      }

    } catch (e) {
      // Handle errors (you can use Get.snackbar to show errors in the UI)
      print("Error fetching campaigns: $e");
      Get.snackbar('Error', 'Failed to fetch campaigns: $e', snackPosition: SnackPosition.BOTTOM);
    }
  }
}
