import 'package:get/get.dart';

import '../../../../Parents/parentMessageCenter/controllers/parent_message_center_controller.dart';

class ParentMessageCenterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentMessageCenterController>(
      () => ParentMessageCenterController(),
    );
  }
}
