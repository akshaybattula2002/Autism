import 'dart:convert';
import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../data/assessment/assessmentType2_service.dart';
import '../../../model/assessmentType2_model.dart';

class AssessmentQuestion3Controller extends GetxController {
  final AssessmentType2Service _service = AssessmentType2Service();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  late final String assessmentId;
  late final String childId;

  var isLoading = true.obs;
  var assessment = AssessmentType2(assessmentId: '', titles: []).obs; // SINGLE assessment
  var answersMap = <String, int>{}.obs;

  late final String childName;
  late final String informantName;
  late final String relation;
  late final String gender;
  late final String dob;
  late final String age;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    assessmentId = args["assessmentId"]?.toString() ?? '';
    childId = args["child_id"]?.toString() ?? '';
    childName = args["childName"] ?? '';
    informantName = args["informantName"] ?? '';
    relation = args["relation"] ?? '';
    gender = args["gender"] ?? '';
    dob = args["dob"] ?? '';
    age = args["age"] ?? '';

    fetchAssessment();
  }

  Future<void> fetchAssessment() async {
    try {
      isLoading(true);

      // Fetch ONE assessment
      final fetchedAssessment = await _service.fetchAssessmentType2Details(
        assessmentId: assessmentId,
      );

      if (fetchedAssessment.titles.isEmpty) {
        Get.snackbar("No Data", "We couldn't find any assessment data.");
        return;
      }

      // Assign the single assessment
      assessment.value = fetchedAssessment;

      // Debug print to verify data structure
      print("=== DEBUG ASSESSMENT DATA ===");
      print("Assessment ID: ${assessment.value.assessmentId}");
      print("Number of titles: ${assessment.value.titles.length}");
      for (var i = 0; i < assessment.value.titles.length; i++) {
        var title = assessment.value.titles[i];
        print("Title ${i + 1}: ${title.titleName} (ID: ${title.titleId})");
        print("Number of questions: ${title.questions.length}");
        if (title.questions.isNotEmpty) {
          print("First question: ${title.questions[0].question}");
        }
      }

    } catch (e) {
      Get.snackbar("Error", "Failed to load assessment data: $e");
      print("Error fetching assessment: $e");
    } finally {
      isLoading(false);
    }
  }

  void selectAnswer(String questionId, int answer) {
    answersMap[questionId] = answer;
    answersMap.refresh(); // <-- Important! triggers UI update

    _savePartialAnswers();
  }

  Future<void> _savePartialAnswers() async {
    try {
      final existing = await _secureStorage.read(key: "type2_partial_answers_$childId");
      Map<String, dynamic> stored = existing != null ? json.decode(existing) : {};
      stored.addAll(answersMap);
      await _secureStorage.write(
        key: "type2_partial_answers_$childId",
        value: json.encode(stored),
      );
    } catch (e) {
      print("Error saving partial answers: $e");
    }
  }

  double parseAge(String ageStr) {
    // Example: "1 years, 7 months"
    final yearReg = RegExp(r'(\d+)\s*years?');
    final monthReg = RegExp(r'(\d+)\s*months?');

    int years = 0;
    int months = 0;

    final yMatch = yearReg.firstMatch(ageStr);
    if (yMatch != null) years = int.parse(yMatch.group(1)!);

    final mMatch = monthReg.firstMatch(ageStr);
    if (mMatch != null) months = int.parse(mMatch.group(1)!);

    return years + (months / 12);
  }
  bool isAgeInRange(String childAgeStr, String rangeStr) {
    double childAge = parseAge(childAgeStr);

    final parts = rangeStr.split('-');
    if (parts.length != 2) return true; // If API range is invalid, show anyway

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


  Future<void> submitAssessment() async {
    if (answersMap.isEmpty) {
      Get.snackbar("Warning", "Please answer at least one question");
      return;
    }

    try {
      isLoading(true);

      final titleIds = <int>[];
      final questionIds = <int>[];
      final answerValues = <int>[];

      // Only include questions in child's age range
      for (var title in assessment.value.titles) {
        for (var question in title.questions) {
          if (!isAgeInRange(age, question.age)) continue;

          final qIdStr = question.id;
          final qId = int.tryParse(qIdStr) ?? 0;

          // Only include questions that have been answered
          if (answersMap.containsKey(qIdStr)) {
            titleIds.add(int.tryParse(title.titleId) ?? 0);
            questionIds.add(qId);
            answerValues.add(answersMap[qIdStr]!);
          }
        }
      }

      if (questionIds.isEmpty) {
        Get.snackbar("Warning", "No questions answered for this age range.");
        return;
      }

      final userId = await _secureStorage.read(key: "user_id");
      if (userId == null || userId.isEmpty) throw Exception("User ID missing");

      // FIX: Ensure all required fields are included and properly formatted
      final payload = {
        "user_id": userId,
        "child_id": childId,
        "assessment_id": assessmentId,
        "child_name": childName,          // Use the controller's field
        "infomint": informantName,        // Use the controller's field
        "relation": relation,             // Use the controller's field
        "age": age,                       // Use the controller's field
        "title_ids": titleIds,
        "question_ids": questionIds,
        "answers": answerValues,
      };

      print("Submitting payload: ${json.encode(payload)}");

      final response = await _service.submitAssessmentType2(
        assessmentId: assessmentId,
        childId: childId,
        payload: payload,
      );
      print(response);
      if (response["status"] == "success") {
        Get.back();

        Get.snackbar("Success", response["message"] ?? "Assessment submitted");
        // Clear partial answers after successful submission
        // Navigate back or to next screen
      } else {
        Get.snackbar("Error", response["message"] ?? "Submission failed");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to submit: $e");
      print("Error submitting assessment: $e");

      // Debug: Print the actual error details
      if (e.toString().contains("422")) {
        Get.snackbar("Validation Error", "Please check all required fields are filled");
      }
    } finally {
      isLoading(false);
    }
  }
}