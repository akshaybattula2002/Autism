import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:quickalert/quickalert.dart'; // add this package
import '../../../../data/Child/childDelete_service.dart';
import '../../../../data/Child/childList_service.dart';
import '../../../../model/childList_model.dart';

class ParentChildDetailsController extends GetxController {
  var isLoading = true.obs;
  var childData = Rxn<Child>(); // store ONE child

  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  final ChildListService _childService = ChildListService();
  final ChildDeleteService _deleteService = ChildDeleteService(); // new

  late int childId;

  @override
  void onInit() {
    super.onInit();
    childId = Get.arguments['child_id'];   // receive from previous page
    fetchChildDetails();
  }

  Future<void> fetchChildDetails() async {
    try {
      isLoading.value = true;

      String? userId = await _storage.read(key: "user_id");

      if (userId == null || userId.isEmpty) {
        print("User ID missing in secure storage");
        return;
      }

      Map<String, dynamic> formData = {
        "user_id": userId,
        "id": childId,
      };

      // service returns List<Child>
      List<Child> result = await _childService.fetchChildList(formData);

      if (result.isNotEmpty) {
        childData.value = result.first;   // << pick first record
      } else {
        print("No child data found!");
      }
    } finally {
      isLoading.value = false;
    }
  }

  /// Delete child with confirmation
  void confirmAndDelete() async {
    QuickAlert.show(
      context: Get.context!,
      type: QuickAlertType.confirm,
      title: 'Are you sure?',
      text: 'Do you really want to delete this child?',
      confirmBtnText: 'Yes',
      cancelBtnText: 'No',
      onConfirmBtnTap: () async {
        Get.back(); // close the dialog
        await deleteChild();
      },
    );
  }

  Future<void> deleteChild() async {
    try {
      isLoading.value = true;

      bool success = await _deleteService.deleteChild(childId.toString());

      if (success) {
        Get.back(); // close current detail page
        // Show success snackbar
        Get.snackbar(
          "Deleted",
          "Child has been deleted successfully.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade600,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 2),
        );


        // Pop back twice

      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to delete child: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
