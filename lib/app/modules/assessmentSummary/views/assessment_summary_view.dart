import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/customAppbar.dart';
import '../controllers/assessment_summary_controller.dart';

class AssessmentSummaryView extends StatelessWidget {
  const AssessmentSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller (it will automatically set the data in onInit())
    final AssessmentSummaryController controller = Get.put(AssessmentSummaryController());

    return Scaffold(
      appBar: const CustomAppBar(
        showDrawerIcon: false,
        title: 'Assessment Summary',
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                controller.title.value,
                style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                ),
              ),
              const SizedBox(height: 12),
              Text(
                controller.description.value,
                style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total Score: ${controller.totalScore.value}",
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent
                    ),
                  ),
                  Icon(
                    Icons.star_rate,
                    color: Colors.orangeAccent,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                "Level: ${controller.level.value}",
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Suggestion: ${controller.suggestion.value}",
                style: const TextStyle(fontSize: 16, color: Colors.black),
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: () => Get.back(), // Use GetX navigation
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    iconColor: Colors.blueAccent,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    "Back",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
