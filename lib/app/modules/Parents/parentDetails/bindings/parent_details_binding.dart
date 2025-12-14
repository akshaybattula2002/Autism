import 'package:get/get.dart';

import '../controllers/parent_details_controller.dart';

class ParentDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentDetailsController>(
      () => ParentDetailsController(),
    );
  }
}
