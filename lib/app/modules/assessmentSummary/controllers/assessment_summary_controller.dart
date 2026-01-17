import 'package:get/get.dart';

class AssessmentSummaryController extends GetxController {
  var title = "".obs;
  var description = "".obs;
  var totalScore = 0.obs;
  var level = "".obs;
  var suggestion = "".obs;

  @override
  void onInit() {
    super.onInit();

    // Get the arguments passed to the screen
    final arguments = Get.arguments;

    // Set the data from arguments or use default values if null
    title.value = arguments['title'] ?? "No Title";
    description.value = arguments['description'] ?? "No Description";
    totalScore.value = arguments['total'] ?? 0;
    level.value = arguments['level'] ?? "No Level";
    suggestion.value = arguments['suggestion'] ?? "No Suggestion";
  }
}
