import 'package:get/get.dart';

import '../controllers/ngodetails1_controller.dart';

class Ngodetails1Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Ngodetails1Controller>(
      () => Ngodetails1Controller(),
    );
  }
}
