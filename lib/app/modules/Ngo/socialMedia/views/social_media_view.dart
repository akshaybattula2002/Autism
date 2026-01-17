import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/social_media_controller.dart';

class SocialMediaView extends GetView<SocialMediaController> {
  const SocialMediaView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(SocialMediaController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(
        title: 'Social Media',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (ctrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: ctrl.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Social Channels",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.lightBlue,
                  ),
                ),
                const SizedBox(height: 20),

                _buildTextField(
                  icon: FontAwesomeIcons.instagram,
                  color: Colors.pinkAccent,
                  label: "Instagram",
                  controller: ctrl.instagramCtrl,
                ),
                const SizedBox(height: 14),

                _buildTextField(
                  icon: FontAwesomeIcons.facebook,
                  color: Colors.blueAccent,
                  label: "Facebook",
                  controller: ctrl.facebookCtrl,
                ),
                const SizedBox(height: 14),

                _buildTextField(
                  icon: FontAwesomeIcons.linkedin,
                  color: Colors.indigo,
                  label: "LinkedIn",
                  controller: ctrl.linkedinCtrl,
                ),
                const SizedBox(height: 14),

                _buildTextField(
                  icon: FontAwesomeIcons.xTwitter,
                  color: Colors.black87,
                  label: "Twitter",
                  controller: ctrl.twitterCtrl,
                ),

                const SizedBox(height: 30),

                /// SAVE BUTTON
                Obx(() => ElevatedButton(
                  onPressed: ctrl.isSubmitting.value
                      ? null
                      : () {
                    ctrl.submitSocialMedia();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lightBlue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: ctrl.isSubmitting.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                    "Save",
                    style: TextStyle(
                        color: Colors.white, fontSize: 16),
                  ),
                )),
              ],
            ),
          ),
        );
      }),
    );
  }

  /// --- Reusable Text Field Widget ---
  Widget _buildTextField({
    required IconData icon,
    required Color color,
    required String label,
    required TextEditingController controller,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),

          Expanded(
            child: TextFormField(
              controller: controller,
              decoration: InputDecoration(
                labelText: label,
                border: InputBorder.none,
                hintText: "$label URL",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
