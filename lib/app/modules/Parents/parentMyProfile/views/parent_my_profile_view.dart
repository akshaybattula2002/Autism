import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/parent_my_profile_controller.dart';

class ParentMyProfileView extends StatelessWidget {
  const ParentMyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ParentMyProfileController());

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'Update Profile',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = controller.profileData;

        if (data.isEmpty) {
          return const Center(child: Text("No profile data found."));
        }

        return Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  _buildInfoTile("Name", data["parent_name"]),
                  _buildInfoTile("Email", data["email"]),
                  _buildInfoTile("Phone", data["phone"]),
                  _buildInfoTile("Address", data["address"]),
                  _buildInfoTile("City", data["city"]),
                  _buildInfoTile("State", data["state"]),
                  _buildInfoTile("PIN", data["pin"]),
                  _buildInfoTile("Gender", data["gender"]),
                  _buildInfoTile("Profession", data["profession"]),
                  const SizedBox(height: 100), // Extra space for the bottom button
                ],
              ),
            ),

            // Positioned button at bottom
            Positioned(
              left: 18,
              right: 18,
              bottom: 20,
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // Pass the profile data including new fields
                    Get.toNamed('/edit-profile', arguments: {
                      "id": data["id"],
                      "name": data["parent_name"],
                      "email": data["email"],
                      "phone": data["phone"],
                      "address": data["address"],
                      "city": data["city"],
                      "state": data["state"],
                      "pin": data["pin"],
                      "gender": data["gender"],
                      "profession": data["profession"],
                      "aadhar_path": data["aadhar_path"],
                    });
                  },
                  icon: const Icon(Icons.edit, color: Colors.white),
                  label: const Text(
                    "Edit Profile",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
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
            width: 120,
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
