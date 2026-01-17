import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../data/Child/childList_service.dart';
import '../../../model/childList_model.dart';
import '../../../routes/app_pages.dart';

class ParentAssessmentChildListController extends GetxController {
  final isLoading = false.obs;
  final children = <Child>[].obs;

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final ChildListService _childListService = ChildListService();

  @override
  void onInit() {
    super.onInit();
    fetchChildrenList();
  }

  Future<void> fetchChildrenList() async {
    try {
      isLoading.value = true;

      String? userId = await _secureStorage.read(key: "user_id");

      if (userId == null || userId.isEmpty) {
        print("Error: User ID not found");
        isLoading.value = false;
        return;
      }

      Map<String, dynamic> formData = {
        "user_id": userId,
        "limit": 100,
        "start": 0,
      };

      final result = await _childListService.fetchChildList(formData);

      children.assignAll(result);
    } catch (e) {
      print("Error fetching child list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// Navigate to Early Assessment
  void goToAssessment(String childId) {
    Get.toNamed(
      Routes.PARENT_EARLY_ASSESSMENT,   // <-- UPDATED ROUTE
      arguments: {"child_id": childId},
    );
  }
}
