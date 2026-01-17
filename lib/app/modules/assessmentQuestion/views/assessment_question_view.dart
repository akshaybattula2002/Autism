import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/customAppbar.dart';
import '../controllers/assessment_question_controller.dart';

class AssessmentQuestionView extends StatefulWidget {
  const AssessmentQuestionView({super.key});

  @override
  State<AssessmentQuestionView> createState() => _AssessmentQuestionViewState();
}

class _AssessmentQuestionViewState extends State<AssessmentQuestionView> {
  final AssessmentQuestionController controller = Get.put(AssessmentQuestionController());
  late String domainTitle;
  late String assessmentId;
  late String childId;

  final List<String> scoringLabels = ["Rarely", "Sometimes", "Frequently", "Mostly", "Always"];

  @override
  void initState() {
    super.initState();

    final args = Get.arguments ?? {};
    domainTitle = args['domainTitle'] ?? "";
    assessmentId = args['assessmentId'] ?? "";
    childId = args['child_id'] ?? ""; // <-- Get childId from arguments

    if (assessmentId.isNotEmpty) {
      controller.loadAssessmentFromApi(assessmentId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: domainTitle,
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (controller.titles.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...controller.titles.map((title) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title.titleName,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    ...title.questions.asMap().entries.map((entry) {
                      final q = entry.value;
                      final qNum = entry.key + 1;

                      return AssessmentItem(
                        itemNo: qNum,
                        question: q.question,
                        currentScore: controller.scores[q.id] ?? 0,
                        scoringLabels: scoringLabels,
                        onScoreChanged: (val) {
                          controller.scores[q.id] = val;
                        },
                      );
                    }).toList(),
                    const Divider(height: 30),
                  ],
                );
              }).toList(),

              const SizedBox(height: 20),
              // <-- Submit button with loading indicator
              Obx(() {
                return controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : Column(
                  children: [
                    buildSubmitButton(
                      "Submit Assessment",
                          () => controller.submitAssessment(assessmentId, childId),
                    ),
                    const SizedBox(height: 20),
                    buildBackButton(),
                  ],
                );
              }),
            ],
          ),
        );
      }),
    );
  }

  // Submit button
  Widget buildSubmitButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.lightBlue,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }

  // Back button
  Widget buildBackButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Get.back(); // Navigate back to the previous screen
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey, // Light grey color for the back button
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: const Text(
          "Back",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}

/// --------------------------------------------------------------
/// Updated AssessmentItem widget
/// --------------------------------------------------------------
class AssessmentItem extends StatefulWidget {
  final int itemNo;
  final String question;
  final int currentScore;
  final List<String> scoringLabels;
  final bool isReadOnly;
  final Function(int)? onScoreChanged;

  const AssessmentItem({
    super.key,
    required this.itemNo,
    required this.question,
    required this.currentScore,
    required this.scoringLabels,
    this.isReadOnly = false,
    this.onScoreChanged,
  });

  @override
  State<AssessmentItem> createState() => _AssessmentItemState();
}

class _AssessmentItemState extends State<AssessmentItem> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${widget.itemNo}. ${widget.question}",
          style: TextStyle(
            fontSize: 16,
            color: widget.isReadOnly ? Colors.grey : Colors.black,
          ),
        ),
        Column(
          children: List.generate(widget.scoringLabels.length, (index) {
            final value = index + 1;
            return Row(
              children: [
                Radio<int>(
                  value: value,
                  groupValue: widget.currentScore,
                  onChanged: widget.isReadOnly
                      ? null
                      : (val) {
                    if (val != null) widget.onScoreChanged?.call(val);
                  },
                ),
                Text(
                  widget.scoringLabels[index],
                  style: TextStyle(
                    fontSize: 16,
                    color: widget.isReadOnly ? Colors.grey : Colors.black,
                  ),
                ),
              ],
            );
          }),
        ),
      ],
    );
  }
}
