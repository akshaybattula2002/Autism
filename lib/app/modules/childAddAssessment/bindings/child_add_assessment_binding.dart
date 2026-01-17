import 'package:get/get.dart';

import '../controllers/child_add_assessment_controller.dart';

class ChildAddAssessmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChildAddAssessmentController>(
      () => ChildAddAssessmentController(),
    );
  }
}
