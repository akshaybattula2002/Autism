import 'package:autism/app/constants/parentCustomDrawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/appColors.dart';
import '../../../constants/customAppbar.dart';
import '../../../constants/customDrawer.dart';
import '../../../routes/app_pages.dart';
import '../controllers/child_assessmentpage_controller.dart';

class ChildAssessmentpageView extends GetView<ChildAssessmentpageController> {
  const ChildAssessmentpageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const ParentCustomDrawer(),

      appBar: CustomAppBar(
        title: "Child Assessment",
      ),
      body: Obx(() {
        // Display loading indicator if fetching data
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // If no assessments are available
        if (controller.assessments.isEmpty) {
          return Center(
            child: Text(
              'No child assessments available yet.',
              style: TextStyle(
                color: AppColors.darkBlue.withOpacity(0.6),
                fontSize: 16,
              ),
            ),
          );
        }

        // If assessments are available, display them in a custom Card layout
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.assessments.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final assessment = controller.assessments[index];

            return AssessmentCard(
              childName: assessment.childName ?? 'No Child Name',
              assessmentName: assessment.assessmentName ?? 'Unnamed Assessment',
              createdAtFormatted: assessment.createdAtFormatted ?? 'No date available',
              userName: assessment.userName ?? 'Unknown User',
              totalScore: assessment.totalScore ?? 0,
              level: assessment.level ?? 'No Level',
              suggestion: assessment.suggestion ?? 'No Suggestion',
              id: assessment.id.toString(),  // Pass id to the card
              onTap: () {
                // Navigate to the assessment details page with the selected assessment
                Get.toNamed(
                  Routes.CHILD_ASSESSMENTDETAILS,
                  arguments: {'id': assessment.id},
                )?.then((_) {
                  // Refetch the campaigns list after returning
                  controller.fetchAssessments(); // Ensure this method reloads the list
                });
              },
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.addNewAssessment,
        backgroundColor: AppColors.orange,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Add Assessment",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class AssessmentCard extends StatelessWidget {
  final String childName;
  final String assessmentName;
  final String createdAtFormatted;
  final String userName;
  final int totalScore;
  final String level;
  final String suggestion;
  final String id; // Add id field
  final VoidCallback onTap;

  const AssessmentCard({
    super.key,
    required this.childName,
    required this.assessmentName,
    required this.createdAtFormatted,
    required this.userName,
    required this.totalScore,
    required this.level,
    required this.suggestion,
    required this.id, // Add id parameter
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Child Name: $childName',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.darkBlue.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Assessment: $assessmentName',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.darkBlue.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Created At: $createdAtFormatted',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.darkBlue.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'User: $userName',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.darkBlue.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Total Score: $totalScore',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.darkBlue.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Level: $level',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.darkBlue.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Suggestion: $suggestion',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.darkBlue.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            // Right side with arrow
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
