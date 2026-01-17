import 'package:autism/app/model/assessmentList_model.dart';
import 'package:get/get.dart';
import '../../../../data/assessment/assessmentList_service.dart';

class ParentEarlyAssessmentController extends GetxController {
  final AssessmentListService _assessmentService = AssessmentListService();

  var assessmentList = <AssessmentItem>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAssessments();
  }

  Future<void> fetchAssessments() async {
    try {
      isLoading.value = true;
      final list = await _assessmentService.getAssessments();
      assessmentList.value = list;
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to load assessments",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
