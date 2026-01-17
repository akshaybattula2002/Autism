import 'package:get/get.dart';

import '../../../data/assessment/assessmentDetailsList_service.dart';
import '../../../model/answerDetails_model.dart';

class ChildAssessmentdetailsController extends GetxController {
  var id = 0;  // The ID you're passing to the service (likely user_id or child_id)
  var isLoading = false.obs;
  var assessmentsList = <dynamic>[].obs; // List to store all assessments

  final AnswerDetailsService _answerDetailsService = AnswerDetailsService();

  @override
  void onInit() {
    super.onInit();
    id = Get.arguments['id'] ?? 0; // Default to 0 if the id is not passed
    print('Received ID: $id');
  }

  @override
  void onReady() {
    super.onReady();
    fetchAnswerDetails();
  }

  Future<void> fetchAnswerDetails() async {
    isLoading.value = true;

    try {
      print("Fetching answer details for ID: $id");
      // Pass the id to fetch data from the service
      final result = await _answerDetailsService.fetchAnswerDetails(id.toString());

      print("Fetched data: $result"); // Log the fetched data for debugging

      if (result != null) {
        // Store the entire response list in the assessmentsList variable
        assessmentsList.value = result;
        print('Updated assessmentsList: $assessmentsList');
      } else {
        print('Error: No data returned.');
      }
    } catch (error) {
      print('Error fetching answer details: $error');
    } finally {
      isLoading.value = false;
    }
  }
}
