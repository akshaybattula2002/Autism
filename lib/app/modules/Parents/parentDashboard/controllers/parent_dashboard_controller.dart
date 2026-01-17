import 'package:get/get.dart';
import 'package:autism/app/routes/app_pages.dart';

class ParentDashboardController extends GetxController {
  void onParentDashboardItemTap(String title) {
    switch (title) {
      case "Profile":
        Get.offNamed(Routes.PARENT_PROFILE);
        break;
      case "Assessment":
        Get.offNamed(Routes.PARENT_EARLY_ASSESSMENT);
        break;
      case "Reports":
        Get.offNamed(Routes.PARENT_REPORTS);
        break;
      case "Appointment Details":
        Get.offNamed(Routes.PARENT_APPOINTMENT_DETAILS);
        break;
      case "Message Center":
        Get.offNamed(Routes.PARENT_MESSAGE_CENTER);
        break;
      case "Search":
        Get.offNamed(Routes.PARENT_SEARCH_SCREEN);
        break;
      case "My Network":
        Get.offNamed(Routes.PARENT_MY_NETWORK);
        break;
      default:
        Get.snackbar("Info", "Clicked on $title");
    }
  }
}
