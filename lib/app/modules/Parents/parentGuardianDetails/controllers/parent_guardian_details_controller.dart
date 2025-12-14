import 'package:get/get.dart';

class ParentGuardianDetailsController extends GetxController {
  var isLoading = true.obs;

  // Dummy guardian profile data
  var profileData = <String, String>{
    "parent_name": "John Doe",
    "email": "john.doe@example.com",
    "phone": "+1 234 567 890",
    "address": "123 Sunshine Avenue, New York, USA",
    "city": "New York City",
    "state": "New York",
    "country": "United States",
    "pin": "10001",
    "gender": "Male",
    "profession": "Software Engineer",
    "aadhar_card": "1234-5678-9012",
  }.obs;

  @override
  void onInit() {
    super.onInit();
    fetchGuardianDetails();
  }

  // Fake loading and populate dummy data
  Future<void> fetchGuardianDetails() async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 1)); // simulate loading
      // Data already set in profileData map
    } finally {
      isLoading.value = false;
    }
  }
}
