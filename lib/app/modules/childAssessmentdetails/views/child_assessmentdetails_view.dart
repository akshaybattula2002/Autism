import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/customAppbar.dart';
import '../controllers/child_assessmentdetails_controller.dart';

class ChildAssessmentdetailsView extends GetView<ChildAssessmentdetailsController> {
  const ChildAssessmentdetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    // Using GetView to access the controller
    final controller = Get.find<ChildAssessmentdetailsController>();

    return Scaffold(
      appBar: CustomAppBar(
        title: "Assessment Details",
        showDrawerIcon: false,
      ),
      body: Obx(() {
        // Loading state
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // If the assessmentResponse list is empty or null, show an error message
        if (controller.assessmentsList.isEmpty) {
          return const Center(child: Text('No data found for the given ID.'));
        }

        // If data is available, display the assessment details
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.builder(
            itemCount: controller.assessmentsList.length,
            itemBuilder: (context, index) {
              final assessment = controller.assessmentsList[index]; // Get each assessment

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Assessment Name
                    Text(
                      'Assessment Name: ${assessment['assessment_name'] ?? 'N/A'}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Child Name: ${assessment['child_name'] ?? 'N/A'}',
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Total Score: ${assessment['total_score'] ?? 'N/A'}',
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Level: ${assessment['level'] ?? 'N/A'}',
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Suggestions: ${assessment['suggestion'] ?? 'N/A'}',
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 16),


                    // // Show type_two_details only if it's not null or empty
                    // if (assessment['type_two_details'] != null && assessment['type_two_details'].isNotEmpty)
                    //   Padding(
                    //     padding: const EdgeInsets.only(bottom: 16.0),
                    //     child: Text(
                    //       'Type Two Details: ${assessment['type_two_details']}',
                    //       style: const TextStyle(
                    //         fontSize: 16,
                    //         fontWeight: FontWeight.bold,  // Same as the child name format
                    //       ),
                    //     ),
                    //   ),

                    // Assessment Questions Section
                    const Text(
                      'Assessment Questions:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    ..._buildAssessmentDetails(assessment['assessment_details_parsed'] ?? []),
                  ],
                ),
              );
            },
          ),
        );
      }),
    );
  }

  // Helper method to build the questions and answers UI
  List<Widget> _buildAssessmentDetails(List details) {
    return details.map<Widget>((detail) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              detail['title_name'] ?? 'N/A',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ..._buildQuestions(detail['questions'] ?? []),
          ],
        ),
      );
    }).toList();
  }

  // Helper method to build the questions and answers UI
  List<Widget> _buildQuestions(List questions) {
    return questions.map<Widget>((question) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Q${question['question_id']}: ${question['question_text'] ?? 'N/A'}',
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              'Answer: ${question['answer_text'] ?? 'N/A'}',
              style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      );
    }).toList();
  }
}
