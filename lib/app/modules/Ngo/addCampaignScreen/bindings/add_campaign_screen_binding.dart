import 'package:get/get.dart';

import '../controllers/add_campaign_screen_controller.dart';

class AddCampaignScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddCampaignScreenController>(
      () => AddCampaignScreenController(),
    );
  }
}
