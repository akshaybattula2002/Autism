import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:autism/app/routes/app_pages.dart';

class DashboardController extends GetxController {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final RxString userName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final storedName = await _secureStorage.read(key: 'user_name');
    userName.value = storedName ?? 'User'; // fallback if not found
  }

  void onDashboardItemTap(String title) {
    switch (title) {
      case "Profile":
        Get.offNamed(Routes.PROFILE);
        break;
      case "Campaign":
        Get.offNamed(Routes.CAMPAIGN);
        break;
      case "Message Center":
        Get.offNamed(Routes.MESSAGE_CENTER);
        break;
      case "Search":
        Get.offNamed(Routes.SEARCH_SCREEN);
        break;
      case "Post a Job / Assignment":
        Get.offNamed(Routes.JOB_ASSIGNMENT);
        break;
      case "The Network":
        Get.offNamed(Routes.THE_NETWORK);
        break;
      default:
        Get.snackbar('Tapped', 'Navigating to $title');
        break;
    }
  }
}
