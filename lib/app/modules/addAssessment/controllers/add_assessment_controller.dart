import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../assessmentSummary/controllers/assessment_summary_controller.dart';
import '../../assessmentSummary/views/assessment_summary_view.dart';


class AddAssessmentController extends GetxController {
  // ---------------- Social domain questions ----------------
  final Map<int, String> socialQuestions = {
    1: "Does the child consistently avoid or fail to maintain typical eye contact when interacting with people?",
    2: "Does the child rarely or never offer a reciprocal smile in response to a friendly social approach or greeting?",
    3: "Does the child often appear withdrawn, preferring to be alone and showing indifference to others?",
    4: "Does the child fail to initiate social contact or show interest in engaging others?",
    5: "How difficult is it to engage the child in a shared or meaningful interaction with a person?",
    6: "Does the child struggle to adjust their behavior appropriately to fit a given social setting (e.g., market, relative's house)?",
    7: "Does the child usually play alone, often engaging in the same limited or repetitive play routines?",
    8: "Does the child have significant difficulty understanding or participating in turn-taking activities (like games or conversation)?",
    9: "Does the child lack age-appropriate peer friendships or struggle to sustain them over time?",
  };

  // ---------------- Emotional Responsiveness domain questions ----------------
  final Map<int, String> emotionalQuestions = {
    10: "Are the child's emotional reactions often inappropriate or inconsistent with the situation (e.g., laughing when someone is hurt)?",
    11: "Does the child often exhibit highly excessive or intense emotional responses (e.g., extreme meltdown over a minor change)?",
    12: "Does the child show repetitive or unusual emotional expressions (e.g., strange giggling or crying) that appear self-directed?",
    13: "Does the child often demonstrate a reduced or absent awareness of physical dangers (e.g., height, traffic, sharp objects)?",
    14: "Does the child frequently become highly excited or agitated without any clear external trigger or cause?",
  };

  // ---------------- Speech-Language and Communication domain questions ----------------
  final Map<int, String> speechQuestions = {
    15: "Did the child develop and then lose any previously acquired speech skills?",
    16: "Does the child rarely or inefficiently use non-verbal cues (pointing, waving, head nods) to express needs or ideas?",
    17: "Does the child often use the same words, phrases, or scripts over and over, regardless of the context?",
    18: "Does the child frequently repeat words or phrases spoken by others (either immediately or delayed)?",
    19: "Does the child often make high-pitched, infantile squeals or other non-speech noises that are unusual for their age?",
    20: "Does the child struggle to start conversations or keep a back-and-forth dialogue going for more than a few exchanges?",
    21: "Does the child often use words or sounds that are nonsensical or only meaningful to them (jargon)?",
    22: "Does the child frequently confuse 'I' and 'you' when speaking (e.g., saying \"You want a cookie\" when they mean \"I want a cookie\")?",
    23: "Does the child often misunderstand the social rules or true intent behind communication (e.g., sarcasm, figures of speech)?",
  };

  // ---------------- Behavior Patterns domain questions ----------------
  final Map<int, String> behaviorQuestions = {
    24: "Does the child exhibit frequent, repetitive body movements (e.g., hand flapping, rocking, spinning, finger flicking)?",
    25: "Does the child show an unusual or intense emotional preoccupation or attachment to specific, non-toy objects (e.g., string, fan, piece of paper)?",
    26: "Is the child significantly more hyperactive, restless, or impulsive than typical for their age?",
    27: "Does the child frequently engage in physically or verbally aggressive actions toward others?",
    28: "Does the child have frequent, intense, and prolonged temper tantrums?",
    29: "Does the child intentionally hurt themselves (e.g., head banging, biting, scratching)?",
    30: "Is the child highly resistant to minor changes in routine, environment, or objects, often becoming distressed when things are not the same?",
  };

  // ---------------- Sensory domain questions ----------------
  final Map<int, String> sensoryQuestions = {
    31: "Does the child show an extreme over-reaction or distress to typical sensory input (e.g., certain sounds, bright lights, specific clothing textures)?",
    32: "Does the child frequently zone out or stare intensely at nothing for extended periods?",
    33: "Does the child show difficulty smoothly following an object with their eyes?",
    34: "Does the child look at objects in unusual ways (e.g., side-glancing, staring at lights, focusing on reflections)?",
    35: "Does the child demonstrate an unusually high tolerance or lack of reaction to painful stimuli (e.g., injury, extreme temperatures)?",
    36: "Does the child frequently examine objects or people inappropriately by smelling, repetitive touching, or tasting them?",
  };

  // ---------------- Cognitive Component domain questions ----------------
  final Map<int, String> cognitiveQuestions = {
    37: "Does the child's ability to focus and sustain attention vary significantly and unpredictably?",
    38: "Does the child frequently take an unusually long time to respond to questions, instructions, or their name?",
    39: "Does the child possess a highly specific or unusual memory skill (e.g., memorizing train schedules, birth dates, or historical facts)?",
    40: "Does the child demonstrate exceptional skills or talents in a specific, narrow area (e.g., music, mathematics, art) that far exceed their overall ability?",
  };

  // ---------------- Scores for each domain ----------------
  final socialScores = <int, int>{}.obs;
  final emotionalScores = <int, int>{}.obs;
  final speechScores = <int, int>{}.obs;
  final behaviorScores = <int, int>{}.obs;
  final sensoryScores = <int, int>{}.obs;
  final cognitiveScores = <int, int>{}.obs;

  // ---------------- Domain totals ----------------
  int get socialTotal => socialQuestions.keys.fold(0, (sum, key) => sum + (socialScores[key] ?? 0));
  int get emotionalTotal => emotionalQuestions.keys.fold(0, (sum, key) => sum + (emotionalScores[key] ?? 0));
  int get speechTotal => speechQuestions.keys.fold(0, (sum, key) => sum + (speechScores[key] ?? 0));
  int get behaviorTotal => behaviorQuestions.keys.fold(0, (sum, key) => sum + (behaviorScores[key] ?? 0));
  int get sensoryTotal => sensoryQuestions.keys.fold(0, (sum, key) => sum + (sensoryScores[key] ?? 0));
  int get cognitiveTotal => cognitiveQuestions.keys.fold(0, (sum, key) => sum + (cognitiveScores[key] ?? 0));
  int get grandTotal => socialTotal + emotionalTotal + speechTotal + behaviorTotal + sensoryTotal + cognitiveTotal;

  // ---------------- Update score for a given domain ----------------
  void updateScore(String domain, int item, int score) {
    if (domain == "Social") socialScores[item] = score;
    else if (domain == "Emotional") emotionalScores[item] = score;
    else if (domain == "Speech") speechScores[item] = score;
    else if (domain == "Behavior") behaviorScores[item] = score;
    else if (domain == "Sensory") sensoryScores[item] = score;
    else if (domain == "Cognitive") cognitiveScores[item] = score;
    update();
  }

  // ---------------- Assessment Results ----------------
  final List<Map<String, String>> assessmentResults = [
    {
      "title": "No Autism",
      "description": "General parental guidance and monitoring of developmental milestones. No specific autism-related intervention required."
    },
    {
      "title": "Mild Autism (Score 70–106)",
      "description": "1. Social Skills Training: Utilize social stories, video modeling, and peer-mediated groups. 2. Educational Setting: Full inclusion with consultative support. 3. Therapy: Targeted behavioral therapy."
    },
    {
      "title": "Moderate Autism (Score 107–153)",
      "description": "1. Behavioral Program: ABA or IBT program. 2. Communication: Intensive Speech-Language Therapy. 3. Education: Specialized classroom placement. 4. Therapy: Occupational Therapy for sensory integration."
    },
    {
      "title": "Severe Autism (Score >153)",
      "description": "1. Behavior Management: 1:1 behavioral interventions. 2. Functional Skills: ADLs and safety skills. 3. Communication: Focus on functional communication. 4. Setting: Highly structured environment."
    },
  ];

  // ---------------- Submit Assessment with Validation ----------------
  void submitAssessment() {
    // Combine all scores
    final allScores = {
      ...socialScores,
      ...emotionalScores,
      ...speechScores,
      ...behaviorScores,
      ...sensoryScores,
      ...cognitiveScores,
    };

    // Total number of questions
    final totalQuestions = socialQuestions.length +
        emotionalQuestions.length +
        speechQuestions.length +
        behaviorQuestions.length +
        sensoryQuestions.length +
        cognitiveQuestions.length;

    // Check for incomplete answers
    if (allScores.length < totalQuestions || allScores.values.any((score) => score == 0)) {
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

    // Determine result based on grand total
    Map<String, String> result;
    if (grandTotal <= 69) result = assessmentResults[0];
    else if (grandTotal <= 106) result = assessmentResults[1];
    else if (grandTotal <= 153) result = assessmentResults[2];
    else result = assessmentResults[3];

    // Pass data to summary controller
    final summaryController = Get.put(AssessmentSummaryController());
    // summaryController.setAssessment(result["title"]!, result["description"]!);

    // Navigate to Assessment Summary page
    Get.to(() => AssessmentSummaryView());

    print("Assessment Submitted: Grand Total = $grandTotal, Result: ${result["title"]}");
  }
}
