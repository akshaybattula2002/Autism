import 'package:get/get.dart';

import '../controllers/assessment_question2_controller.dart';

class AssessmentQuestion2Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssessmentQuestion2Controller>(
      () => AssessmentQuestion2Controller(),
    );
  }
}
