import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/contact_details_screen_controller.dart';

class ContactDetailsScreenView extends GetView<ContactDetailsScreenController> {
  const ContactDetailsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ContactDetailsScreenController>();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        title: 'Contact Details',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        // Show loading spinner if data not loaded yet
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _headerSection(controller),
              const SizedBox(height: 24),
              _infoGroup(controller, [
                _infoRow(FontAwesomeIcons.user, "Full Name", controller.fullName.value),
                _infoRow(FontAwesomeIcons.venusMars, "Gender", controller.gender.value),
                _infoRow(FontAwesomeIcons.userTie, "Profession", controller.nameType.value),
                _infoRow(FontAwesomeIcons.envelope, "Email", controller.email.value),
                _infoRow(FontAwesomeIcons.phone, "Phone", controller.phoneNumber.value),
              ]),
              const SizedBox(height: 28),
              _sectionTitle("Social Channels"),
              const SizedBox(height: 12),
              _infoGroup(controller, [
                _socialRow(FontAwesomeIcons.instagram, "Instagram", controller.instagram.value, Colors.pink),
                _socialRow(FontAwesomeIcons.facebook, "Facebook", controller.facebook.value, Colors.blue),
                _socialRow(FontAwesomeIcons.linkedin, "LinkedIn", controller.linkedin.value, Colors.blueAccent),
                _socialRow(FontAwesomeIcons.xTwitter, "Twitter", controller.twitter.value, Colors.lightBlue),
              ]),
              const SizedBox(height: 28),
// ----------------- Edit / Delete Buttons -----------------
// ----------------- Edit / Delete Buttons with Icons -----------------
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () => controller.editContact(), // just call the controller

                        icon: const Icon(Icons.edit, color: Colors.white, size: 18),
                        label: const Text(
                          "Edit",
                          style: TextStyle(color: Colors.white, fontSize: 13),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.darkBlue, // same as Save button
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () => controller.deleteContact(context), // ✅ updated
                        icon: const Icon(Icons.delete, color: Colors.white, size: 18),
                        label: Obx(() => controller.isDeleting.value
                            ? const Text("Deleting...", style: TextStyle(color: Colors.white, fontSize: 13))
                            : const Text("Delete", style: TextStyle(color: Colors.white, fontSize: 13))),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.lightBlue,
                          side: BorderSide(color: Colors.transparent),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                    ),
                  ),
                ],
              )
            ],
          ),
        );
      }),
    );
  }

  Widget _headerSection(ContactDetailsScreenController controller) {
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
            child: const Icon(FontAwesomeIcons.user, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              controller.fullName.value,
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

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        color: AppColors.darkBlue,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _infoGroup(ContactDetailsScreenController controller, List<Widget> children) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lightBlue.withOpacity(0.2)),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.08), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i != children.length - 1) Divider(color: AppColors.lightBlue.withOpacity(0.2), height: 18),
          ]
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.darkBlue.withOpacity(0.8), size: 18),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14.5,
                  color: AppColors.darkBlue.withOpacity(0.9),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value.isNotEmpty ? value : "N/A",
                style: TextStyle(fontSize: 14, color: AppColors.darkBlue.withOpacity(0.8)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _socialRow(IconData icon, String platform, String value, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            "$platform: ${value.isNotEmpty ? value : 'N/A'}",
            style: TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
