import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/assessment/assessment_services.dart';
import '../../../model/assessment_model.dart';

class AssessmentQuestionController extends GetxController {
  var titles = <AssessmentTitle>[].obs;
  var scores = <String, int>{}.obs;
  var isLoading = false.obs;

  // New Rx variables to store assessment results
  RxInt totalScore = 0.obs;
  RxString level = ''.obs;
  RxString suggestion = ''.obs;

  final AssessmentService _service = AssessmentService();

  Future<void> loadAssessmentFromApi(String assessmentId) async {
    try {
      Assessment assessment = await _service.fetchAssessmentDetails(assessmentId: assessmentId);
      titles.value = assessment.titles;

      scores.clear();
      for (var t in assessment.titles) {
        for (var q in t.questions) {
          scores[q.id] = 0;
        }
      }

      // Reset results
      totalScore.value = 0;
      level.value = '';
      suggestion.value = '';
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to load assessment",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      print("Error loading assessment: $e");
    }
  }

  Future<void> submitAssessment(String assessmentId, String childId) async {
    if (scores.values.any((score) => score == 0)) {
      Get.snackbar(
        "Incomplete Assessment",
        "Please answer all questions before submitting.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    try {
      isLoading.value = true;

      List<int> titleIds = [];
      List<int> questionIds = [];
      List<int> answers = [];

      for (var t in titles) {
        for (var q in t.questions) {
          titleIds.add(int.parse(t.titleId.toString()));
          questionIds.add(int.parse(q.id));
          answers.add(scores[q.id]!);
        }
      }

      final payload = {
        "status": "0",
        "title_ids": titleIds,
        "question_ids": questionIds,
        "answers": answers,
      };

      final res = await _service.submitAssessment(
        assessmentId: assessmentId,
        payload: payload,
        childId: childId,
      );

      if (res["success"] == true || res["status"] == "success") {
        final data = res["data"];
        if (data != null) {
          totalScore.value = data["total"] ?? 0;
          level.value = data["level"] ?? '';
          suggestion.value = data["suggestion"] ?? '';
        }

        // Navigate to summary page and pass arguments
        Get.toNamed('/assessment-summary', arguments: {
          'title': "Assessment Result",
          'description': res["message"] ?? "Assessment submitted successfully",
          'total': totalScore.value,
          'level': level.value,
          'suggestion': suggestion.value,
        });


      } else {
        Get.snackbar(
          "Error",
          res["message"] ?? "Failed to submit assessment",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
        );
      }
    } catch (e, stackTrace) {
      Get.snackbar(
        "Error",
        "Error submitting assessment",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
      print("Error submitting assessment: $e");
      print(stackTrace);
    } finally {
      isLoading.value = false;
    }
  }}
