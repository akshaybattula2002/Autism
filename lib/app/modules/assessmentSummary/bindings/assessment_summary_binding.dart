import 'package:get/get.dart';

import '../controllers/assessment_summary_controller.dart';

class AssessmentSummaryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssessmentSummaryController>(
      () => AssessmentSummaryController(),
    );
  }
}
