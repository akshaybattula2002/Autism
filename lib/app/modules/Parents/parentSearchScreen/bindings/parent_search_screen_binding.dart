import 'package:get/get.dart';

import '../controllers/parent_search_screen_controller.dart';

class ParentSearchScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentSearchScreenController>(
      () => ParentSearchScreenController(),
    );
  }
}
