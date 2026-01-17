import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../../constants/customDrawer.dart';
import '../controllers/campaign_controller.dart';
import '../../../../routes/app_pages.dart';



class CampaignView extends GetView<CampaignController> {
  const CampaignView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const CustomDrawer(),
      appBar: const CustomAppBar(
        title: 'Campaign Page',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Obx(() {
                if (controller.campaigns.isEmpty) {
                  return Center(
                    child: Text("No campaigns available."),
                  );
                }
                return ListView.separated(
                  itemCount: controller.campaigns.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final campaign = controller.campaigns[index];
                    return CampaignCard(
                      title: campaign.title,
                      campaignTypeId: campaign.campaignTypeId,  // Pass campaign type ID
                      status: campaign.status,  // Pass status instead of description
                      onTap: () {
                        Get.toNamed(
                          Routes.CAMPAIGN_DETAIL_SCREEN,
                          arguments: {
                            'id': campaign.id,
                            'title': campaign.title,
                            'status': campaign.status,  // Pass status to details screen
                          },
                        )?.then((_) {
                        // Refetch the campaigns list after returning
                        controller.fetchCampaignList(); // Ensure this method reloads the list
                        });
                      },
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.toNamed(Routes.ADD_CAMPAIGN_SCREEN)?.then((_) {
            // Refetch the campaigns list after adding a new campaign
            controller.fetchCampaignList();
          });
        },        backgroundColor: AppColors.orange,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Add Campaign",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class CampaignCard extends StatelessWidget {
  final String title;
  final int campaignTypeId;  // Removed description, added status
  final String status;  // New status field
  final VoidCallback onTap;

  const CampaignCard({
    required this.title,
    required this.campaignTypeId,
    required this.status,  // Required to display the status
    required this.onTap,
  });

  String getSocialChannel() {
    switch (campaignTypeId) {
      case 1:
        return 'Social Media';
      case 2:
        return 'Email';
      case 3:
        return 'WhatsApp';
      default:
        return 'Unknown';  // Fallback if campaign type is not recognized
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.lightBlue.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: AppColors.darkBlue.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.orange.withOpacity(0.2),
              child: Icon(
                Icons.campaign,
                color: AppColors.orange,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkBlue,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.share_outlined,
                        size: 16,
                        color: AppColors.lightBlue.withOpacity(0.8),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          getSocialChannel(),  // Show the correct channel based on campaignTypeId
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.darkBlue.withOpacity(0.8),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // Display the status instead of description
                  Text(
                    status,  // Display campaign status
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkBlue.withOpacity(0.8),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 18,
              color: AppColors.lightBlue.withOpacity(0.7),
            ),
          ],
        ),
      ),
    );
  }
}
