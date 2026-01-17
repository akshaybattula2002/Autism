import 'package:get/get.dart';

import '../controllers/child_assessmentdetails_controller.dart';

class ChildAssessmentdetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChildAssessmentdetailsController>(
      () => ChildAssessmentdetailsController(),
    );
  }
}
