import 'package:get/get.dart';

import '../controllers/add_assessment_controller.dart';

class AddAssessmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddAssessmentController>(
      () => AddAssessmentController(),
    );
  }
}
