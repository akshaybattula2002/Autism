import 'package:get/get.dart';

import '../controllers/job_assignment_controller.dart';

class JobAssignmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobAssignmentController>(
      () => JobAssignmentController(),
    );
  }
}
