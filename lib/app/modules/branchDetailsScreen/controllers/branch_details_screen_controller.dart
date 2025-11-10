import 'package:get/get.dart';
import '../../../data/Branch/branchDetails_service.dart';
import '../../../model/branch_model.dart';

class BranchDetailsScreenController extends GetxController {
  final BranchDetailsService _branchService = BranchDetailsService();

  var isLoading = true.obs;

  var branchName = "".obs;
  var location = "".obs;
  var website = "".obs;
  var contactPerson = "".obs;
  var phoneNumber = "".obs;
  var address = "".obs;
  var country = "".obs;
  var state = "".obs;
  var pincode = "".obs;
  var googleLocation = "".obs;
  var email = "".obs;

  late final String branchId;

  @override
  void onInit() {
    super.onInit();

    // Safely get branch ID from arguments
    if (Get.arguments != null) {
      // If you passed a String directly
      branchId = Get.arguments.toString();

      // If you passed a Map, use this instead:
      // branchId = (Get.arguments as Map<String, dynamic>)['id'].toString();

      print("Branch ID: $branchId");
      fetchBranchDetails();
    } else {
      Get.snackbar("Error", "No branch ID provided");
      isLoading.value = false;
    }
  }

  Future<void> fetchBranchDetails() async {
    try {
      isLoading.value = true;
      final branchList = await _branchService.fetchBranchDetails(branchId: branchId);

      if (branchList.isNotEmpty) {
        final branch = branchList.first;

        // Update reactive variables with proper data
        branchName.value = branch.branchLocation ?? ""; // Updated from branchLocation
        location.value = branch.branchLocation ?? "";
        website.value = branch.url ?? "";
        contactPerson.value = branch.contactPerson ?? "";
        phoneNumber.value = branch.branchMobile ?? "";
        address.value = branch.branchAddress ?? "";
        country.value = branch.country ?? "";
        state.value = branch.state ?? "";
        pincode.value = branch.pincode ?? "";
        googleLocation.value = branch.latLog ?? "";
        email.value = branch.branchEmail ?? "";

      } else {
        Get.snackbar("Error", "No branch found for this ID");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
