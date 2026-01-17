import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/parent_child_details_controller.dart';

class ParentChildDetailsView extends StatefulWidget {
  const ParentChildDetailsView({super.key});

  @override
  State<ParentChildDetailsView> createState() => _ParentChildDetailsViewState();
}

class _ParentChildDetailsViewState extends State<ParentChildDetailsView> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ParentChildDetailsController());

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'Child Details',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final child = controller.childData.value;

        if (child == null) {
          return const Center(
            child: Text(
              "No child details found",
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        return Column(
          children: [
            // Scrollable details
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      child.name ?? "Unknown",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 25),

                    _buildInfoTile("DOB", child.dob),
                    _buildInfoTile("Gender", child.gender),
                    _buildInfoTile("Grade", child.gradeClass),
                    _buildInfoTile("School", child.school),
                    _buildInfoTile("Address", child.address),
                    _buildInfoTile("City", child.city),
                    _buildInfoTile("State", child.state),
                    _buildInfoTile("Country", child.country),
                    _buildInfoTile("PIN", child.pincode?.toString()),
                  ],
                ),
              ),
            ),

            // Bottom buttons
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                children: [
                  // Expanded(
                  //   child: ElevatedButton.icon(
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: AppColors.lightBlue,
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(12),
                  //       ),
                  //       padding: const EdgeInsets.symmetric(vertical: 14),
                  //     ),
                  //     onPressed: () {
                  //       Get.snackbar("Edit", "Edit Child Profile tapped");
                  //     },
                  //     icon: const Icon(Icons.edit, color: Colors.white),
                  //     label: const Text(
                  //       "Edit",
                  //       style: TextStyle(
                  //         color: Colors.white,
                  //         fontWeight: FontWeight.w600,
                  //         fontSize: 15,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        controller.confirmAndDelete();
                      },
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
              value ?? "-",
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
}
