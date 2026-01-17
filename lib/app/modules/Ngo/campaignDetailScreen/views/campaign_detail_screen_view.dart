import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/api_urls.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../controllers/campaign_detail_screen_controller.dart';

class CampaignDetailScreenView extends GetView<CampaignDetailScreenController> {
  const CampaignDetailScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    // Observe campaign data from the controller
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Campaign Details',
        showDrawerIcon: false,
      ),
      body: Obx(() {
        // Display loading indicator if campaign data is null
        if (controller.campaign.value == null) {
          return Center(child: CircularProgressIndicator());
        }

        final campaign = controller.campaign.value!; // Unwrap the campaign data

        final String title = campaign.title;
        final String description = campaign.description;
        final List<String> socialChannels = campaign.reports ?? [];
        final List<String> photos = campaign.image != null ? [campaign.image!] : [];
        final List<String> videos = campaign.video != null ? [campaign.video!] : [];

        return SingleChildScrollView(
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

              // --- Campaign Description ---
              Text(
                description,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.darkBlue.withOpacity(0.8),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),

              // --- Photos Section ---
// --- Photos Section ---
// --- Photos Section ---
              if (photos.isNotEmpty) ...[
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
                    itemCount: photos.length,
                    itemBuilder: (context, index) {
                      String photoUrl = photos[index];

                      return Container(
                        margin: const EdgeInsets.only(right: 12),
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey.shade200,
                        ),
                        child: Image.network(
                          photoUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(
                              child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                            );
                          },
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Center(child: CircularProgressIndicator());
                          },
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // --- Videos Section (if needed) ---
              if (videos.isNotEmpty) ...[
                Text(
                  'Videos',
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
                    itemCount: videos.length,
                    itemBuilder: (context, index) {
                      String videoPath = videos[index];
                      return Container(
                        margin: const EdgeInsets.only(right: 12),
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey.shade200,
                          image: DecorationImage(
                            image: AssetImage('assets/images/video_thumbnail.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ],
          ),
        );
      }),
    );
  }
}
