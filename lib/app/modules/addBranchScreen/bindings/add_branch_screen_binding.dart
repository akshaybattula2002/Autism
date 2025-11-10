import 'package:get/get.dart';

import '../controllers/add_branch_screen_controller.dart';

class AddBranchScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddBranchScreenController>(
      () => AddBranchScreenController(),
    );
  }
}
