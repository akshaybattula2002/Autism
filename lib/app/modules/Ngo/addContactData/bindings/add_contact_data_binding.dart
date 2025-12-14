import 'package:get/get.dart';

import '../controllers/add_contact_data_controller.dart';

class AddContactDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddContactDataController>(
      () => AddContactDataController(),
    );
  }
}
