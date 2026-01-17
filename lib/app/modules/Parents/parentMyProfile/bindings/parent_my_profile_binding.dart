import 'package:get/get.dart';

import '../controllers/parent_my_profile_controller.dart';

class ParentMyProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentMyProfileController>(
      () => ParentMyProfileController(),
    );
  }
}
