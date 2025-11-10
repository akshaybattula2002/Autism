import 'package:get/get.dart';
import '../../dashboard/views/dashboard_view.dart';
import '../../ngodetails1/views/ngodetails1_view.dart';

class CreateController extends GetxController {
  var selectedUserType = 0.obs;

  void selectUserType(int index) {
    selectedUserType.value = index;
  }

  void proceed() {
    switch (selectedUserType.value) {
      case 0:
        print('Proceed as Parent / Guardian');
        break;
      case 1:
        print('Proceed as NGO / NPO');
        break;
      case 2:
        print('Proceed as Consultant / Specialist');
        break;
      case 3:
        print('Proceed as Care Center / Doctor');
        break;
      case 4:
        print('Proceed as Pre-school');
        break;
      default:
        print('No user type selected');
        return; // Stop if nothing is selected
    }

    // Navigate to Dashboard
    // Get.to(() => Ngodetails1View()); // Make sure your dashboard class name is correct

  }
}
