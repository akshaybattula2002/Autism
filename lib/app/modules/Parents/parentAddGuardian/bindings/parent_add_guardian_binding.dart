import 'package:get/get.dart';

import '../controllers/parent_add_guardian_controller.dart';

class ParentAddGuardianBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentAddGuardianController>(
      () => ParentAddGuardianController(),
    );
  }
}
