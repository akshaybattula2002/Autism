  import 'package:autism/app/modules/dashboard/views/dashboard_view.dart';
import 'package:autism/app/routes/app_pages.dart';
import 'package:get/get.dart';

  import '../../profile/views/profile_view.dart';

  class Ngodetails2Controller extends GetxController {
    //TODO: Implement Ngodetails2Controller

    final count = 0.obs;
    @override
    void onInit() {
      super.onInit();
    }

    @override
    void onReady() {
      super.onReady();
    }

    @override
    void onClose() {
      super.onClose();
    }

    void increment() => count.value++;
    void goToNextPage() {

      Get.toNamed(Routes.DASHBOARD);
    }
  }
