import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/appColors.dart';
import '../../../constants/customAppbar.dart';
import '../controllers/add_assessment_controller.dart';

class AddAssessmentView extends StatefulWidget {
  const AddAssessmentView({super.key}); // using const

  @override
  State<AddAssessmentView> createState() => _AddAssessmentViewState();
}

class _AddAssessmentViewState extends State<AddAssessmentView> {
  final AddAssessmentController controller = Get.put(AddAssessmentController());

  final List<String> scoringLabels = [
    "Rarely",
    "Sometimes",
    "Frequently",
    "Mostly",
    "Always",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        showDrawerIcon: false,
        title: 'Early Assessment',
      ),      body: GetBuilder<AddAssessmentController>(
      builder: (_) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- Social Domain ----------------
              const Text(
                "I. SOCIAL RELATIONSHIP AND RECIPROCITY (9 Items)",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 16),
              ...controller.socialQuestions.entries.map((entry) {
                return AssessmentItem(
                  itemNo: entry.key,
                  question: entry.value,
                  currentScore: controller.socialScores[entry.key] ?? 0,
                  scoringLabels: scoringLabels,
                  onScoreChanged: (val) => controller.updateScore("Social", entry.key, val),
                );
              }).toList(),

              // ---------------- Emotional Domain ----------------
              const SizedBox(height: 16),
              const Text(
                "II. EMOTIONAL RESPONSIVENESS (5 Items)",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 16),
              ...controller.emotionalQuestions.entries.map((entry) {
                return AssessmentItem(
                  itemNo: entry.key,
                  question: entry.value,
                  currentScore: controller.emotionalScores[entry.key] ?? 0,
                  scoringLabels: scoringLabels,
                  onScoreChanged: (val) => controller.updateScore("Emotional", entry.key, val),
                );
              }).toList(),

              // ---------------- Speech-Language Domain ----------------
              const SizedBox(height: 16),
              const Text(
                "III. SPEECH-LANGUAGE AND COMMUNICATION (9 Items)",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 16),
              ...controller.speechQuestions.entries.map((entry) {
                return AssessmentItem(
                  itemNo: entry.key,
                  question: entry.value,
                  currentScore: controller.speechScores[entry.key] ?? 0,
                  scoringLabels: scoringLabels,
                  onScoreChanged: (val) => controller.updateScore("Speech", entry.key, val),
                );
              }).toList(),

              // ---------------- Behavior Patterns Domain ----------------
              const SizedBox(height: 16),
              const Text(
                "IV. BEHAVIOR PATTERNS (7 Items)",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 16),
              ...controller.behaviorQuestions.entries.map((entry) {
                return AssessmentItem(
                  itemNo: entry.key,
                  question: entry.value,
                  currentScore: controller.behaviorScores[entry.key] ?? 0,
                  scoringLabels: scoringLabels,
                  onScoreChanged: (val) => controller.updateScore("Behavior", entry.key, val),
                );
              }).toList(),

              // ---------------- Sensory Domain ----------------
              const SizedBox(height: 16),
              const Text(
                "V. SENSORY ASPECTS (6 Items)",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 16),
              ...controller.sensoryQuestions.entries.map((entry) {
                return AssessmentItem(
                  itemNo: entry.key,
                  question: entry.value,
                  currentScore: controller.sensoryScores[entry.key] ?? 0,
                  scoringLabels: scoringLabels,
                  onScoreChanged: (val) => controller.updateScore("Sensory", entry.key, val),
                );
              }).toList(),

              // ---------------- Cognitive Component Domain ----------------
              const SizedBox(height: 16),
              const Text(
                "VI. COGNITIVE COMPONENT (4 Items)",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 16),
              ...controller.cognitiveQuestions.entries.map((entry) {
                return AssessmentItem(
                  itemNo: entry.key,
                  question: entry.value,
                  currentScore: controller.cognitiveScores[entry.key] ?? 0,
                  scoringLabels: scoringLabels,
                  onScoreChanged: (val) => controller.updateScore("Cognitive", entry.key, val),
                );
              }).toList(),

              const SizedBox(height: 30),

              // ---------------- Submit Button ----------------
              buildSubmitButton("Submit Assessment", controller.submitAssessment),
            ],
          ),
        );
      },
    ),
    );
  }

  // ---------------- Reusable Button ----------------
  Widget buildSubmitButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightBlue,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(
          text,
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}

// ---------------- Reusable Widget for Assessment Item ----------------
class AssessmentItem extends StatefulWidget {
  final int itemNo;
  final String question;
  final int currentScore;
  final List<String> scoringLabels;
  final Function(int) onScoreChanged;

  const AssessmentItem({
    super.key,
    required this.itemNo,
    required this.question,
    required this.currentScore,
    required this.scoringLabels,
    required this.onScoreChanged,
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
        Text("${widget.itemNo}. ${widget.question}", style: const TextStyle(fontSize: 16)),
        Column(
          children: List.generate(widget.scoringLabels.length, (i) {
            final scoreValue = i + 1;
            return Row(
              children: [
                Radio<int>(
                  value: scoreValue,
                  groupValue: widget.currentScore,
                  onChanged: (val) {
                    if (val != null) widget.onScoreChanged(val);
                  },
                ),
                Text(widget.scoringLabels[i]),
              ],
            );
          }),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
