import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/appColors.dart';
import '../../../constants/customAppbar.dart';
import '../controllers/campaign_detail_screen_controller.dart';

class CampaignDetailScreenView extends GetView<CampaignDetailScreenController> {
  const CampaignDetailScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> campaign =
        Get.arguments ?? {'title': '', 'dates': '', 'socialChannels': '', 'photos': [], 'videos': []};

    final String title = campaign['title'] ?? '';
    final List<dynamic> socialChannels = campaign['socialChannels'] is Iterable
        ? campaign['socialChannels']
        : (campaign['socialChannels'] != '' ? [campaign['socialChannels']] : []);
    final List<dynamic> photos = campaign['photos'] is Iterable ? campaign['photos'] : [];
    final List<dynamic> videos = campaign['videos'] is Iterable ? campaign['videos'] : [];

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title : 'Campaign Details',
        showDrawerIcon: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            // --- Title Row ---
            Row(
              children: [
                const Icon(Icons.campaign, color: Colors.orange, size: 30),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkBlue,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // --- Dummy Description Added Here ---
            Text(
              'This is a dummy description about the campaign. It highlights the key objectives, target audience, and overall goals of the campaign to provide context for the shared media below.',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.darkBlue.withOpacity(0.8),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),

            // --- Social Channels Row ---
            Row(
              children: [
                const Icon(Icons.share_outlined, color: Colors.green, size: 24),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    socialChannels.join(', '),
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.darkBlue.withOpacity(0.8),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // --- Photos Section ---
            Text(
              'Photos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.darkBlue,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: photos.isNotEmpty ? photos.length : 1,
                itemBuilder: (context, index) {
                  String photoPath = photos.isNotEmpty ? photos[index] : '';
                  return Container(
                    margin: const EdgeInsets.only(right: 12),
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.grey.shade200,
                      image: photoPath.isEmpty
                          ? const DecorationImage(
                        image: AssetImage('assets/images/logo.png'),
                        fit: BoxFit.cover,
                      )
                          : DecorationImage(
                        image: FileImage(File(photoPath)),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
