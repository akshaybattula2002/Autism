import 'package:get/get.dart';

class CampaignController extends GetxController {
  /// Reactive list of campaigns
  final campaigns = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    // You can load initial campaigns here if needed
  }

  /// Adds a new campaign (for demo purposes)
  void addNewCampaign() {
    campaigns.add({
      'title': 'New Campaign ${campaigns.length + 1}',
      'description': 'This is a sample campaign description.',
      'date': DateTime.now().toString().split(' ').first,
    });
  }

  /// Optionally, you can add methods for deleting or editing campaigns
  void removeCampaign(int index) {
    if (index >= 0 && index < campaigns.length) {
      campaigns.removeAt(index);
    }
  }

  void updateCampaign(int index, Map<String, dynamic> updatedData) {
    if (index >= 0 && index < campaigns.length) {
      campaigns[index] = updatedData;
      campaigns.refresh();
    }
  }
}
