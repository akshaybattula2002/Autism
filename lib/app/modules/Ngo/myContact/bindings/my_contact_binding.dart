import 'package:get/get.dart';

import '../controllers/my_contact_controller.dart';

class MyContactBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyContactController>(
      () => MyContactController(),
    );
  }
}
