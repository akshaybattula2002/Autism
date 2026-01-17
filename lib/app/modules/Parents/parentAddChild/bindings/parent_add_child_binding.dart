import 'package:get/get.dart';

import '../controllers/parent_add_child_controller.dart';

class ParentAddChildBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentAddChildController>(
      () => ParentAddChildController(),
    );
  }
}
