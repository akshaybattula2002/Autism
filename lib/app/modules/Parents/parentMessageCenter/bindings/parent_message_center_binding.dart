import 'package:get/get.dart';

import '../controllers/parent_message_center_controller.dart';



class ParentMessageCenterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentMessageCenterController>(
      () => ParentMessageCenterController(),
    );
  }
}
