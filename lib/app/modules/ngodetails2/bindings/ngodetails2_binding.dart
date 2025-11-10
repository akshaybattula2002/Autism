import 'package:get/get.dart';

import '../controllers/ngodetails2_controller.dart';

class Ngodetails2Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Ngodetails2Controller>(
      () => Ngodetails2Controller(),
    );
  }
}
