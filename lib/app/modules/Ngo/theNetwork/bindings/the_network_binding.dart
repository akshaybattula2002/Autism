import 'package:get/get.dart';

import '../controllers/the_network_controller.dart';

class TheNetworkBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TheNetworkController>(
      () => TheNetworkController(),
    );
  }
}
