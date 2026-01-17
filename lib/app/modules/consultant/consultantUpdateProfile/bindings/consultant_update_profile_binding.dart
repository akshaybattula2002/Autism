import 'package:get/get.dart';

import '../controllers/consultant_update_profile_controller.dart';

class ConsultantUpdateProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConsultantUpdateProfileController>(
      () => ConsultantUpdateProfileController(),
    );
  }
}
