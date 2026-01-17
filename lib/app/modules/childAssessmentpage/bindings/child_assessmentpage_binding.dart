import 'package:get/get.dart';

import '../controllers/child_assessmentpage_controller.dart';

class ChildAssessmentpageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChildAssessmentpageController>(
      () => ChildAssessmentpageController(),
    );
  }
}
