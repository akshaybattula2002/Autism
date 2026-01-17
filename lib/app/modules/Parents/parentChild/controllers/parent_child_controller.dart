import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../../data/Child/childList_service.dart';
import '../../../../routes/app_pages.dart';
import '../../../../model/childList_model.dart';

class ParentChildController extends GetxController {
  final isLoading = false.obs;
  final children = <Child>[].obs; // now stores model instead of map

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final ChildListService _childListService = ChildListService();

  @override
  void onInit() {
    super.onInit();
    fetchChildrenList();
  }

  /// Fetch children from API
  Future<void> fetchChildrenList() async {
    try {
      isLoading.value = true;

      // Read user id
      String? userId = await _secureStorage.read(key: "user_id");

      if (userId == null || userId.isEmpty) {
        print("Error: User ID not found in secure storage.");
        isLoading.value = false;
        return;
      }

      // Form Data for API
      Map<String, dynamic> formData = {
        "user_id": userId,
        "limit": 100,
        "start": 0,
      };

      // Fetch children list
      final result = await _childListService.fetchChildList(formData);

      children.assignAll(result);
    } catch (e) {
      print("Error fetching child list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void addNewChild() {
    Get.toNamed(Routes.PARENT_ADD_CHILD)?.then((_) {
      fetchChildrenList(); // refresh list after adding child
    });
  }
}
