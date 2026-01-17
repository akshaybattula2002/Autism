import 'package:get/get.dart';

import '../controllers/assessment_question3_controller.dart';

class AssessmentQuestion3Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssessmentQuestion3Controller>(
      () => AssessmentQuestion3Controller(),
    );
  }
}
