import 'package:autism/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/branch_details_screen_controller.dart';

class BranchDetailsScreenView extends GetView<BranchDetailsScreenController> {
  const BranchDetailsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    // Fetch branch details when screen loads
    controller.fetchBranchDetails();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'Branch Details',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Branch Header
              _branchHeader(),
              const SizedBox(height: 24),

              _infoGroup([
                _infoRow(FontAwesomeIcons.locationDot, "Branch Location", controller.location.value),
                _infoRow(FontAwesomeIcons.globe, "Website", controller.website.value, isLink: true, onTap: () {
                  if (controller.website.value.isNotEmpty) {
                    Get.toNamed(controller.website.value); // or use url_launcher
                  }
                }),
                _infoRow(FontAwesomeIcons.userTie, "Contact Person", controller.contactPerson.value),
                _infoRow(FontAwesomeIcons.phone, "Phone Number", controller.phoneNumber.value),
                _infoRow(FontAwesomeIcons.house, "Address", controller.address.value),
                _infoRow(FontAwesomeIcons.flag, "Country", controller.country.value),
                _infoRow(FontAwesomeIcons.mapLocationDot, "State", controller.state.value),
                _infoRow(FontAwesomeIcons.envelope, "Pincode", controller.pincode.value),
                _infoRow(FontAwesomeIcons.locationDot, "Google Location", "View on Map", isLink: true, onTap: () {
                  if (controller.googleLocation.value.isNotEmpty) {
                    Get.toNamed(controller.googleLocation.value); // or open with url_launcher
                  }
                }),
              ]),
              const SizedBox(height: 28),
            ],
          ),
        );
      }),
      bottomNavigationBar: _actionButtons(context),
    );
  }

  // 🔹 Branch Header
  Widget _branchHeader() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.lightBlue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lightBlue.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.lightBlue,
            child: const Icon(
              FontAwesomeIcons.building,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              controller.branchName.value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.darkBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 Grouped info section (single clean card-style)
  Widget _infoGroup(List<Widget> children) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lightBlue.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i != children.length - 1)
              Divider(color: AppColors.lightBlue.withOpacity(0.2), height: 18),
          ]
        ],
      ),
    );
  }

  // 🔹 Info Row
  Widget _infoRow(IconData icon, String label, String value,
      {bool isLink = false, VoidCallback? onTap}) {
    return InkWell(
      onTap: isLink ? onTap ?? () {} : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.darkBlue.withOpacity(0.8), size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                      fontSize: 14.5,
                      color: AppColors.darkBlue.withOpacity(0.9),
                      fontWeight: FontWeight.w600,
                    )),
                const SizedBox(height: 4),
                Text(
                  value.isNotEmpty ? value : "N/A",
                  style: TextStyle(
                    fontSize: 14,
                    color: isLink ? AppColors.orange : AppColors.darkBlue.withOpacity(0.8),
                    decoration: isLink ? TextDecoration.underline : TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Bottom Action Buttons
  Widget _actionButtons(BuildContext context) {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // ✅ Always show Edit button
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  Get.toNamed(
                    Routes.ADD_BRANCH_SCREEN,
                    arguments: {
                      'branchData': {
                        'id': controller.branchId,
                        'branchLocation': controller.location.value,
                        'branchAddress': controller.address.value,
                        'country': controller.country.value,
                        'state': controller.state.value,
                        'pincode': controller.pincode.value,
                        'url': controller.website.value,
                        'latLog': controller.googleLocation.value,
                        'branchEmail': controller.email.value,
                        'branchMobile': controller.phoneNumber.value,
                        'contactPerson': controller.contactPerson.value,
                        'branchName': controller.branchName.value,
                      }
                    },
                  );
                },
                icon: const Icon(Icons.edit),
                label: const Text("Edit"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBlue,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            // ✅ Show Delete only if user has NO parentId
            if (!controller.hasParentId.value) ...[
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => controller.deleteBranch(context),
                  icon: const Icon(Icons.delete),
                  label: Obx(() => controller.isDeleting.value
                      ? const Text("Deleting...")
                      : const Text("Delete")),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      );
    });
  }
}
