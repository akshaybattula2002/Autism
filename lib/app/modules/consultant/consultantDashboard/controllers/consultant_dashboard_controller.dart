import 'package:get/get.dart';

class ConsultantDashboardController extends GetxController {
  // No need for 'count' anymore unless required
  void onConsultantDashboardItemTap(String title) {
    switch (title) {
      case "Profile":
        Get.toNamed('/consultant-profile');
        break;
      case "Assessment": // updated
        Get.toNamed('/child-assessmentpage');
        break;
      case "Schedule":
        Get.toNamed('/consultant-schedule');
        break;
      case "Reports":
        Get.toNamed('/consultant-reports');
        break;
      case "Messages":
        Get.toNamed('/consultant-messages');
        break;
      case "Resources":
        Get.toNamed('/consultant-resources');
        break;
      case "Settings":
        Get.toNamed('/consultant-settings');
        break;
      default:
        Get.snackbar("Info", "Clicked on $title");
    }
  }
}
