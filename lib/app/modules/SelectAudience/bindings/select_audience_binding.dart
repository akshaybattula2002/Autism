import 'package:get/get.dart';

import '../controllers/select_audience_controller.dart';

class SelectAudienceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SelectAudienceController>(
      () => SelectAudienceController(),
    );
  }
}
