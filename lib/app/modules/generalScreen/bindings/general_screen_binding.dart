import 'package:get/get.dart';

import '../controllers/general_screen_controller.dart';

class GeneralScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GeneralScreenController>(
      () => GeneralScreenController(),
    );
  }
}
