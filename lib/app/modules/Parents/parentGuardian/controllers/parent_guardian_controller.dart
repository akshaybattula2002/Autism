import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart'; // Import the secure storage package
import '../../../../data/guardian/guardianList_service.dart';
import '../../../../model/guardianList_model.dart';
import '../../../../routes/app_pages.dart';

class ParentGuardianController extends GetxController {
  final isLoading = false.obs;
  final guardians = <Guardian>[].obs; // Reactive list to hold guardian data
  final guardianListService = GuardianListService();
  final FlutterSecureStorage _storage = FlutterSecureStorage(); // Secure storage instance

  @override
  void onInit() {
    super.onInit();
    fetchGuardians(); // Fetch guardians when the controller is initialized
  }

  // Fetch guardians from the API
  void fetchGuardians() async {
    try {
      isLoading.value = true;

      // Retrieve user_id from secure storage
      String? userId = await _storage.read(key: 'user_id');
      print('User ID from secure storage: $userId');


      if (userId == null) {
        print('No user_id found in secure storage');
        Get.snackbar('Error', 'User ID not found in secure storage',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white
        );
        return; // Exit if no user ID is found
      }

      final Map<String, dynamic> formData = {
        'user_id': userId,

        // Add other parameters if needed
      };

      final guardianList = await guardianListService.fetchGuardianList(formData);

      guardians.assignAll(guardianList); // Assign fetched data to guardians list
    } catch (e) {
      print('Error fetching guardians: $e');
      Get.snackbar('Error', 'Failed to fetch guardian data',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white
      );
    } finally {
      isLoading.value = false; // Stop loading once the fetch operation is complete
    }
  }

  // Navigate to add a new guardian
  void addNewBranch() {
    Get.toNamed(Routes.PARENT_ADD_GUARDIAN);
  }
}
