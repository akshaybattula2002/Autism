import 'package:get/get.dart';

import '../controllers/contact_details_screen_controller.dart';


class ContactDetailsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ContactDetailsScreenController>(
      () => ContactDetailsScreenController(),
    );
  }
}
