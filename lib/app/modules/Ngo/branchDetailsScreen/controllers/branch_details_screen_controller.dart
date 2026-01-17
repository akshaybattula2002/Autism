import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:quickalert/quickalert.dart';
import '../../../../data/Branch/branchDetails_service.dart';
import '../../../../model/branch_model.dart';

class BranchDetailsScreenController extends GetxController {
  final BranchDetailsService _branchService = BranchDetailsService();

  var isLoading = true.obs;
  var isDeleting = false.obs;
  var hasParentId = false.obs; // 👈 will control visibility of edit/delete buttons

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
  final _secureStorage = const FlutterSecureStorage();

  @override
  void onInit() {
    super.onInit();
    _checkParentId(); // 👈 check secure storage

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

  /// 🔹 Check secure storage for parentId
  Future<void> _checkParentId() async {
    final parentId = await _secureStorage.read(key: "parent_id");
    hasParentId.value = parentId != null && parentId.isNotEmpty;
    print("🔍 Parent ID in storage: $parentId");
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



  /// Delete branch with confirmation and success feedback
  Future<void> deleteBranch(BuildContext context) async {
    QuickAlert.show(
      context: context,
      type: QuickAlertType.confirm,
      title: "Delete Branch",
      text: "Are you sure you want to delete this branch?",
      confirmBtnText: "Delete",
      cancelBtnText: "Cancel",
      confirmBtnColor: Colors.redAccent,
      onConfirmBtnTap: () async {
        Navigator.of(context).pop(); // close the confirmation alert
        try {
          isDeleting.value = true;

          final result = await _branchService.deleteBranch(branchId: branchId);

          if (result) {
            Get.back(); // go back to branch list

            // ✅ Show success snackbar and go back
            Get.snackbar(
              "Success",
              "Branch deleted successfully",
              backgroundColor: Colors.green,
              colorText: Colors.white,
              snackPosition: SnackPosition.BOTTOM,
              margin: const EdgeInsets.all(12),
            );

          } else {
            QuickAlert.show(
              context: context,
              type: QuickAlertType.error,
              title: "Failed",
              text: "Could not delete the branch. Please try again.",
            );
          }
        } catch (e) {
          QuickAlert.show(
            context: context,
            type: QuickAlertType.error,
            title: "Error",
            text: e.toString(),
          );
        } finally {
          isDeleting.value = false;
        }
      },
    );
  }
}
