import 'package:get/get.dart';

import '../controllers/parent_my_network_controller.dart';

class ParentMyNetworkBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentMyNetworkController>(
      () => ParentMyNetworkController(),
    );
  }
}
