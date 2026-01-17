import 'package:get/get.dart';

import '../controllers/consultant_registration_controller.dart';

class ConsultantRegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConsultantRegistrationController>(
      () => ConsultantRegistrationController(),
    );
  }
}
