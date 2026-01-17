import 'package:get/get.dart';

import '../../controllers/parent_guardian_details_controller.dart';


class ParentGuardianDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentGuardianDetailsController>(
      () => ParentGuardianDetailsController(),
    );
  }
}
