import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/assessment/assessmentAnswerList_service.dart'; // Import the service
import '../../../model/answerList_model.dart';
import '../../../model/assessment_model.dart'; // Import the Assessment model
import '../../../routes/app_pages.dart'; // Adjust the route imports as needed

class ChildAssessmentpageController extends GetxController {
  final isLoading = false.obs;
  final assessments = <AssessmentResponse>[].obs; // Reactive list to hold assessment data

  // Assuming AssessmentListService is used to fetch the data
  final AssessmentListService assessmentListService = AssessmentListService();

  @override
  void onInit() {
    super.onInit();
    fetchAssessments(); // Fetch assessments when the controller is initialized
  }

  // Fetch assessments from the API
  void fetchAssessments() async {
    try {
      isLoading.value = true; // Show loading spinner

      // Call the service to fetch the assessment list
      AssessmentListResponse response = await assessmentListService.fetchAssessmentList();

      // Update the reactive list with fetched data
      assessments.value = response.assessments;

    } catch (e) {
      print('Error fetching assessments: $e');
      Get.snackbar(
        'Error',
        'Failed to fetch assessments',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false; // Stop loading once the fetch operation is complete
    }
  }

  // Navigate to the page for adding a new assessment
  void addNewAssessment() {
    Get.toNamed(Routes.PARENT_ASSESSMENT_CHILD_LIST)?.then((_) {
    // Refetch the campaigns list after returning
    fetchAssessments(); // Ensure this method reloads the list
    });
  }
}
