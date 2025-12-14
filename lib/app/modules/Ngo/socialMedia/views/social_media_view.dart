import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../constants/appColors.dart';
import '../../../constants/customAppbar.dart';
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
      body: SingleChildScrollView(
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
                    color: AppColors.lightBlue),
              ),
              const SizedBox(height: 20),

              // Social media verification rows
              _buildSocialVerifyRow(
                  ctrl, FontAwesomeIcons.instagram, "Instagram",
                  Colors.pinkAccent, ctrl.isInstagramVerified),
              const SizedBox(height: 14),
              _buildSocialVerifyRow(
                  ctrl, FontAwesomeIcons.facebook, "Facebook",
                  Colors.blueAccent, ctrl.isFacebookVerified),
              const SizedBox(height: 14),
              _buildSocialVerifyRow(
                  ctrl, FontAwesomeIcons.linkedin, "LinkedIn",
                  Colors.indigo, ctrl.isLinkedinVerified),
              const SizedBox(height: 14),
              _buildSocialVerifyRow(
                  ctrl, FontAwesomeIcons.xTwitter, "Twitter",
                  Colors.black87, ctrl.isTwitterVerified),

              const SizedBox(height: 30),

            ],
          ),
        ),
      ),
    );
  }

  // --- Social Media Rows (Reusable)
  Widget _buildSocialVerifyRow(
      SocialMediaController ctrl,
      IconData icon,
      String name,
      Color color,
      RxBool verifiedFlag,
      ) {
    return Obx(() => Container(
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
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 10),
          verifiedFlag.value
              ? Row(
            children: const [
              Icon(Icons.check_circle, color: Colors.green, size: 20),
              SizedBox(width: 4),
              Text(
                "Verified",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          )
              : ElevatedButton(
            onPressed: () {
              verifiedFlag.value = true;
              Get.snackbar(
                "Verification",
                "$name account verified successfully!",
                backgroundColor: Colors.green.shade600,
                colorText: Colors.white,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              padding: const EdgeInsets.symmetric(
                  horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text("Verify",
                style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    ));
  }
}
