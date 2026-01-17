import 'package:get/get.dart';

import '../controllers/parent_child_details_controller.dart';


class ParentChildDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentChildDetailsController>(
      () => ParentChildDetailsController(),
    );
  }
}
