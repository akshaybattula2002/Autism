import 'package:get/get.dart';

import '../../../../data/ProfileSave/profileDetail_service.dart';

class MyProfileController extends GetxController {
  var isLoading = false.obs;
  var profileData = <String, dynamic>{}.obs;

  final ProfileDetailsService _profileService = ProfileDetailsService();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  void fetchProfile() async {
    try {
      isLoading(true);

      final response = await _profileService.fetchProfileDetails();

      if (response.containsKey("lists") && response["lists"].isNotEmpty) {
        profileData.value = response["lists"][0];
      }
    } catch (e) {
      print("Error fetching profile: $e");
    } finally {
      isLoading(false);
    }
  }

  void updateLogo(String newLogoUrl) {
    profileData['logo'] = newLogoUrl;
    update();
  }
}
