import 'package:get/get.dart';

import '../controllers/campaign_detail_screen_controller.dart';

class CampaignDetailScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CampaignDetailScreenController>(
      () => CampaignDetailScreenController(),
    );
  }
}
