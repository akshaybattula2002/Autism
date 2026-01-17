import 'package:get/get.dart';

import '../controllers/parent_appointment_details_controller.dart';

class ParentAppointmentDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentAppointmentDetailsController>(
      () => ParentAppointmentDetailsController(),
    );
  }
}
