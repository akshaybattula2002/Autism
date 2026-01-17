import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import '../../../../api_helper/response/exception.dart';
import '../../../../data/Branch/branchList_service.dart';
import '../../../../model/branch_model.dart';
import '../../../../routes/app_pages.dart';

class BranchScreenController extends GetxController {
  final BranchService _branchService = BranchService();

  final branches = <Branch>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  String? userId;

  @override
  void onInit() {
    super.onInit();
    loadUserIdAndFetchBranches();
  }

  Future<void> loadUserIdAndFetchBranches() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Read user ID from secure storage
      userId = await _secureStorage.read(key: 'user_id');

      if (userId == null || userId!.isEmpty) {
        errorMessage.value = "User not logged in!";
        return;
      }

      // Fetch branches
      final branchListResponse = await _branchService.getBranchList(
        userId: userId!,
      );

      // Assign the fetched branches
      branches.assignAll(branchListResponse.lists);
    } on FetchDataException catch (e) {
      errorMessage.value = e.msg ?? "Failed to fetch branches";
    } catch (e) {
      errorMessage.value = "Unexpected error: $e";
    } finally {
      isLoading.value = false;
    }
  }

  void addNewBranch() {
    Get.toNamed(Routes.ADD_BRANCH_SCREEN)?.then((_) {
      loadUserIdAndFetchBranches(); // refresh list after adding
    });
  }

  void openBranchDetails(String branchId) {
    Get.toNamed(Routes.BRANCH_DETAILS_SCREEN, arguments: branchId)?.then((_) {
      // Refresh the branch list when coming back
      loadUserIdAndFetchBranches();
    });
  }
}
