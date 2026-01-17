import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/parent_guardian_details_controller.dart';

class ParentGuardianDetailsView extends StatefulWidget {
  const ParentGuardianDetailsView({super.key});

  @override
  State<ParentGuardianDetailsView> createState() =>
      _ParentGuardianDetailsViewState();
}

class _ParentGuardianDetailsViewState extends State<ParentGuardianDetailsView> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ParentGuardianDetailsController());

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'Guardian Details',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.profileData.isEmpty) {
          return const Center(child: Text("Failed to load data"));
        }

        final data = controller.profileData;

        return Column(
          children: [
            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    // Name
                    Text(
                      data["parent_name"] ?? "No Name Provided",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Info fields
                    _buildInfoTile("Email", data["email"]),
                    _buildInfoTile("Phone", data["phone"]),
                    _buildInfoTile("Address", data["address"]),
                    _buildInfoTile("City", data["city"]),
                    _buildInfoTile("State", data["state"]),
                    _buildInfoTile("Country", data["country"]),
                    _buildInfoTile("PIN", data["pin"]),
                    _buildInfoTile("Gender", data["gender"]),
                    _buildInfoTile("Profession", data["profession"]),

                    const SizedBox(height: 35),
                  ],
                ),
              ),
            ),

            // Delete button at the bottom
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () => _showDeleteConfirmationDialog(controller),
                      icon: const Icon(Icons.delete, color: Colors.white),
                      label: const Text(
                        "Delete",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  // Info Tile
  Widget _buildInfoTile(String title, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              "$title:",
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value?.isEmpty ?? true ? "Not Provided" : value!,
              style: const TextStyle(
                fontSize: 14.5,
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Show Delete Confirmation Dialog
  void _showDeleteConfirmationDialog(ParentGuardianDetailsController controller) {
    QuickAlert.show(
      context: context,
      type: QuickAlertType.confirm,
      title: 'Confirm Deletion',
      text: "Are you sure you want to delete this Guardian's profile? This action cannot be undone.",
      confirmBtnText: 'Delete',
      cancelBtnText: 'Cancel',
      onCancelBtnTap: () {
        Get.back(); // Close the dialog
      },
      onConfirmBtnTap: () async {
        // Call the delete function from the controller
        await controller.deleteGuardian(controller.id.value);
        // Close the dialog
        Get.back();
      },
    );
  }
}


