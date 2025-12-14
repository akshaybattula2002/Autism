import 'package:get/get.dart';

import '../../../messageCenter/controllers/message_center_controller.dart';

class MessageCenterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MessageCenterController>(
      () => MessageCenterController(),
    );
  }
}
