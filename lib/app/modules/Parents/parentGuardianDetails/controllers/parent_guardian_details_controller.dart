import 'dart:convert'; // To parse JSON
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import '../../../../data/guardian/guardianDelete_service.dart';
import '../../../../data/guardian/guardianList_service.dart';
import '../../../../model/guardianList_model.dart';

class ParentGuardianDetailsController extends GetxController {
  var isLoading = true.obs;
  var profileData = <String, String>{}.obs; // Map to store profile data
  var id = ''.obs;
  var userId = ''.obs;
  var guardians = <Guardian>[].obs;

  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  final GuardianListService _guardianListService = GuardianListService();
  final DeleteGuardianService _deleteGuardianService = DeleteGuardianService(); // Add DeleteGuardianService

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments as Map<String, dynamic>;

    id.value = arguments['id'].toString(); // Convert id to string
    print('Parent ID: ${id.value}');
    fetchUserId();
  }

  // Fetch userId from secure storage
  Future<void> fetchUserId() async {
    try {
      print('Fetching userId from secure storage...');
      String? storedUserId = await _secureStorage.read(key: 'user_id');
      if (storedUserId != null) {
        userId.value = storedUserId;
        print('Found userId: ${userId.value}');
        fetchGuardianList(); // Now fetch the guardian list after getting the userId
      } else {
        print('userId not found in secure storage');
      }
    } catch (e) {
      print('Error fetching userId: $e');
    }
  }

  // Fetch guardian list based on the id (and userId, if needed)
  Future<void> fetchGuardianList() async {
    try {
      isLoading.value = true; // Set loading to true before API call
      print('Fetching guardian list for user: ${userId.value}, parentId: ${id.value}');

      Map<String, dynamic> formData = {
        'user_id': userId.value, // Pass the userId
        'id': id.value, // Pass the parent id
      };

      List<Guardian> fetchedGuardians = await _guardianListService.fetchGuardianList(formData);

      print('Response from guardian list service: $fetchedGuardians');

      if (fetchedGuardians.isNotEmpty) {
        // Let's assume the first guardian in the list is the one we need
        Guardian guardian = fetchedGuardians.first;

        // Populate profileData with the fetched guardian details
        profileData.value = {
          'parent_name': guardian.userName, // Assuming userName is the parent name
          'email': guardian.email,
          'phone': guardian.phone,
          'address': guardian.address,
          'city': guardian.city,
          'state': guardian.state,
          'country': guardian.country,
          'pin': guardian.pincode.toString(),
          'gender': guardian.gender,
          'profession': guardian.profession,
          'aadhar_card': guardian.aadhaarImagePath,
        };

        print('Guardian profile data: $profileData');
      } else {
        print('No guardians found');
      }

      guardians.value = fetchedGuardians;
      isLoading.value = false; // Set loading to false after API call
    } catch (e) {
      isLoading.value = false; // Set loading to false in case of error
      print('Error fetching guardian list: $e');
    }
  }

  // Method to delete a guardian
// Method to delete a guardian
  Future<void> deleteGuardian(String guardianId) async {
    try {
      print('Deleting guardian with ID: $guardianId');

      // Call the delete guardian service
      final response = await _deleteGuardianService.deleteGuardian(id: guardianId);

      print('Response from delete guardian service: $response');

      // Check the response for success
      if (response['status'] == true) {
        // Handle success, remove the guardian from the list, or show a success message
        guardians.removeWhere((guardian) => guardian.id == guardianId); // Optional: Remove from local list
        Get.back(); // Navigate back
        Get.back(); // Navigate back

        Get.snackbar('Success', 'Guardian deleted successfully');
        print('Guardian deleted successfully');
      } else {
        // Handle failure response
        Get.snackbar('Error', response['message'] ?? 'Failed to delete guardian');
        print('Failed to delete guardian: ${response['message']}');
      }
    } catch (e, stackTrace) {
      print('Error deleting guardian: $e');
      print('StackTrace: $stackTrace');
      Get.snackbar('Error', 'Error deleting guardian: $e');
    }
  }
}
