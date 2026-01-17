import 'package:get/get.dart';

import '../controllers/parent_early_assessment_controller.dart';

class ParentEarlyAssessmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentEarlyAssessmentController>(
      () => ParentEarlyAssessmentController(),
    );
  }
}
