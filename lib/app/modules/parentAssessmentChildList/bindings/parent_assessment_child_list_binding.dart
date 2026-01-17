import 'package:get/get.dart';

import '../controllers/parent_assessment_child_list_controller.dart';

class ParentAssessmentChildListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ParentAssessmentChildListController>(
      () => ParentAssessmentChildListController(),
    );
  }
}
