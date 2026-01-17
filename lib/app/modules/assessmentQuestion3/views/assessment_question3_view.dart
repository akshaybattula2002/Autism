import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/customAppbar.dart';
import '../../../model/assessmentType2_model.dart';
import '../controllers/assessment_question3_controller.dart';

class AssessmentQuestion3View extends GetView<AssessmentQuestion3Controller> {
  const AssessmentQuestion3View({super.key});

  // Convert age string like "1 year 11 months" to decimal
  double parseAge(String ageStr) {
    final yearReg = RegExp(r'(\d+)\s*year');
    final monthReg = RegExp(r'(\d+)\s*month');

    int years = 0;
    int months = 0;

    final yMatch = yearReg.firstMatch(ageStr);
    if (yMatch != null) years = int.parse(yMatch.group(1)!);

    final mMatch = monthReg.firstMatch(ageStr);
    if (mMatch != null) months = int.parse(mMatch.group(1)!);

    return years + (months / 12);
  }

  // Check if child's age falls in API range like "4-5.11"
  bool isAgeInRange(String childAgeStr, String rangeStr) {
    double childAge = parseAge(childAgeStr);

    final parts = rangeStr.split('-');
    if (parts.length != 2) return true; // fallback to show question

    double parseRangePart(String s) {
      if (s.contains('.')) {
        final subParts = s.split('.');
        final years = int.tryParse(subParts[0]) ?? 0;
        final months = int.tryParse(subParts[1]) ?? 0;
        return years + months / 12;
      } else {
        return double.tryParse(s) ?? 0;
      }
    }

    double startAge = parseRangePart(parts[0]);
    double endAge = parseRangePart(parts[1]);

    return childAge >= startAge && childAge <= endAge;
  }

  // Convert integer to Roman numeral
  String toRoman(int number) {
    const romanMap = {
      1: 'I', 4: 'IV', 5: 'V', 9: 'IX', 10: 'X', 40: 'XL', 50: 'L',
      90: 'XC', 100: 'C', 400: 'CD', 500: 'D', 900: 'CM', 1000: 'M',
    };

    String roman = '';
    List<int> keys = romanMap.keys.toList()..sort((a, b) => b - a);

    for (var key in keys) {
      while (number >= key) {
        roman += romanMap[key]!;
        number -= key;
      }
    }

    return roman;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Assessment View",
        showDrawerIcon: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final titles = controller.assessment.value.titles
            .map((title) {
          // Filter questions by age range
          final validQuestions = title.questions
              .where((q) => isAgeInRange(controller.age, q.age))
              .toList();
          if (validQuestions.isEmpty) return null;
          return {
            'title': title,
            'questions': validQuestions,
          };
        })
            .where((t) => t != null)
            .toList();

        if (titles.isEmpty) {
          return const Center(child: Text("No assessment data available for this age."));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: titles.length,
                itemBuilder: (context, titleIndex) {
                  final titleData = titles[titleIndex]!;

                  final title = titleData['title'] as AssessmentTitleType2;
                  final questions = titleData['questions'] as List;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title header with Roman numeral and consistent styling
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "${toRoman(titleIndex + 1)}. ${title.titleName}",  // Add Roman numeral before title
                            style: TextStyle(
                              fontSize: 18, // Adjusted font size for better prominence
                              fontWeight: FontWeight.w600, // A little boldness
                              color: Colors.black,  // Roman numeral in blue for better visual hierarchy
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Questions section with consistent UI
                        ...List.generate(
                          questions.length,
                              (qIndex) {
                            final question = questions[qIndex];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Question number with consistent styling
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 28,
                                        height: 28,
                                        margin: const EdgeInsets.only(right: 8, top: 2),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "${qIndex + 1}",
                                            style: const TextStyle(
                                              color: Colors.blueGrey,
                                              fontSize: 16,  // Increased font size
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              question.question,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  // Yes/No radio buttons with consistent styling
                                  Obx(() {
                                    return Row(
                                      children: [
                                        Expanded(
                                          child: RadioListTile<int>(
                                            contentPadding: EdgeInsets.zero,
                                            title: const Text("Yes"),
                                            value: 1,
                                            groupValue: controller.answersMap[question.id.toString()],
                                            onChanged: (val) {
                                              controller.selectAnswer(question.id.toString(), val!);
                                            },
                                          ),
                                        ),
                                        Expanded(
                                          child: RadioListTile<int>(
                                            contentPadding: EdgeInsets.zero,
                                            title: const Text("No"),
                                            value: 0,
                                            groupValue: controller.answersMap[question.id.toString()],
                                            onChanged: (val) {
                                              controller.selectAnswer(question.id.toString(), val!);
                                            },
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            // Submit Button with consistent styling
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Obx(() => SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () {
                    // Collect all visible questions
                    final visibleQuestions = <dynamic>[];
                    for (var title in controller.assessment.value.titles) {
                      for (var question in title.questions) {
                        if (isAgeInRange(controller.age, question.age)) {
                          visibleQuestions.add(question);
                        }
                      }
                    }

                    // Check for unanswered questions
                    final unanswered = visibleQuestions
                        .where((q) => !controller.answersMap.containsKey(q.id))
                        .toList();

                    if (unanswered.isNotEmpty) {
                      Get.snackbar(
                        "Incomplete",
                        "Please answer all questions before submitting.",
                        snackPosition: SnackPosition.BOTTOM,
                      );
                      return;
                    }

                    // All questions answered → submit
                    controller.submitAssessment();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                    "Submit Assessment",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              )),
            ),
          ],
        );
      }),
    );
  }
}
