import 'package:get/get.dart';

import '../controllers/branch_screen_controller.dart';

class BranchScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BranchScreenController>(
      () => BranchScreenController(),
    );
  }
}
