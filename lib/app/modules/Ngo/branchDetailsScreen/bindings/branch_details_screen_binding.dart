import 'package:get/get.dart';

import '../controllers/branch_details_screen_controller.dart';

class BranchDetailsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BranchDetailsScreenController>(
      () => BranchDetailsScreenController(),
    );
  }
}
