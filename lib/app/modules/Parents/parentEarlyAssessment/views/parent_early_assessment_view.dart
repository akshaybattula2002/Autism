import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/appColors.dart';
import '../../../../constants/customAppbar.dart';
import '../../../assessmentQuestion2/views/assessment_question2_view.dart';
import '../controllers/parent_early_assessment_controller.dart';
import '../../../assessmentQuestion/views/assessment_question_view.dart';

class ParentEarlyAssessmentView extends StatelessWidget {
  const ParentEarlyAssessmentView({super.key});

  @override
  Widget build(BuildContext context) {
    final ParentEarlyAssessmentController controller =
    Get.put(ParentEarlyAssessmentController());

    final String? childId = Get.arguments['child_id'];
    print(childId);

    return Scaffold(
      appBar: const CustomAppBar(
        showDrawerIcon: false,
        title: 'Assessment',
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.assessmentList.isEmpty) {
          return const Center(child: Text("No assessments available"));
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: ListView.builder(
            itemCount: controller.assessmentList.length,
            itemBuilder: (context, index) {
              final assessment = controller.assessmentList[index];

              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: AssessmentCard(
                  title: assessment.name.toString(),
                  onTap: () {
                    // -----------------------------
                    // NEW LOGIC – ID BASED ROUTING
                    // -----------------------------
                    if (assessment.id == 1) {
                      Get.to(() => AssessmentQuestionView(),
                          arguments: {
                            "assessmentId": assessment.id.toString(),
                            "domainTitle": assessment.name.toString(),
                            "child_id": childId.toString(),
                          });
                    } else if (assessment.id == 2) {

                      Get.to(() => AssessmentQuestion2View(),
                          arguments: {
                            "assessmentId": assessment.id.toString(),
                            "domainTitle": assessment.name.toString(),
                            "child_id": childId.toString(),
                          });
                    } else {
                      Get.snackbar("Error", "Unknown assessment type");
                    }
                  },
                ),
              );
            },
          ),
        );
      }),
    );
  }
}

class AssessmentCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const AssessmentCard({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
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
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.darkBlue,
            ),
          ),
        ),
      ),
    );
  }
}
