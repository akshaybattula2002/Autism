import 'package:get/get.dart';

import '../controllers/consultant_dashboard_controller.dart';

class ConsultantDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConsultantDashboardController>(
      () => ConsultantDashboardController(),
    );
  }
}
