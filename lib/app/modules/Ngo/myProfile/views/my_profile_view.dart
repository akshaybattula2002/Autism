import 'package:autism/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/my_profile_controller.dart';
import '../../../updateProfile/views/update_profile_view.dart';

class MyProfileView extends StatefulWidget {
  const MyProfileView({super.key});

  @override
  State<MyProfileView> createState() => _MyProfileViewState();
}

class _MyProfileViewState extends State<MyProfileView> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MyProfileController());

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'Organization Profile',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.profileData.isEmpty) {
          return const Center(child: Text("No profile data available"));
        }

        final data = controller.profileData;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              CircleAvatar(
                radius: 45,
                backgroundImage: data["logo"] != null && data["logo"].toString().isNotEmpty
                    ? NetworkImage(data["logo"])
                    : const NetworkImage("https://cdn-icons-png.flaticon.com/512/3135/3135715.png"),
                backgroundColor: Colors.grey.shade200,
              ),
              const SizedBox(height: 12),
              Text(
                data["ngo_name"] ?? "",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Organization Type: ${data["organization_type"] ?? "-"}",
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 25),

              _buildInfoTile("PAN", data["pan"]),
              _buildInfoTile("GST", data["gst"]),
              _buildInfoTile("Employees", data["emp"]),
              _buildInfoTile("Branches", data["branch"]),
              _buildInfoTile("Address", data["address"]),
              _buildInfoTile("City", data["city"]),
              _buildInfoTile("State", data["state"]),
              _buildInfoTile("Country", data["country"]),
              _buildInfoTile("PIN", data["pin"]),
              _buildInfoTile("Website", data["url"]),
              _buildInfoTile("Admin Name", data["person_name"]),
              _buildInfoTile("Description", data["description"]),

              const SizedBox(height: 35),

              SizedBox(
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
                    Get.toNamed(
                      Routes.NGODETAILS1,
                      arguments: {
                        'ngoId': data["id"]?.toString(),
                        'profileData': data, // Pass entire profile data
                      },
                    )?.then((value) {
                      // This will run when user returns from Edit Profile screen
                      controller.fetchProfile(); // Re-fetch updated data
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
              const SizedBox(height: 30),
            ],
          ),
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
