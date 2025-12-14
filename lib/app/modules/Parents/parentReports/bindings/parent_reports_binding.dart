import 'package:get/get.dart';

import '../controllers/parent_reports_controller.dart';

class ParentReportsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentReportsController>(
      () => ParentReportsController(),
    );
  }
}
