import 'package:get/get.dart';

import '../controllers/edit_branch_details_controller.dart';

class EditBranchDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditBranchDetailsController>(
      () => EditBranchDetailsController(),
    );
  }
}
