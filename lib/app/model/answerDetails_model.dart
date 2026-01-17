class AssessmentResponse {
  final int id;
  final int userId;
  final int childId;
  final String childName;
  final int assessmentId;
  final String assessmentName;
  final String assessmentDetails;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String typeTwoDetails;
  final String userName;
  final String userDetails;
  final List<AssessmentDetailsParsed> assessmentDetailsParsed;
  final int totalScore;
  final String level;
  final String suggestion;

  AssessmentResponse({
    required this.id,
    required this.userId,
    required this.childId,
    required this.childName,
    required this.assessmentId,
    required this.assessmentName,
    required this.assessmentDetails,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.typeTwoDetails,
    required this.userName,
    required this.userDetails,
    required this.assessmentDetailsParsed,
    required this.totalScore,
    required this.level,
    required this.suggestion,
  });

  factory AssessmentResponse.fromJson(Map<String, dynamic> json) {
    return AssessmentResponse(
      id: json['id'],
      userId: json['user_id'],
      childId: json['child_id'],
      childName: json['child_name'],
      assessmentId: json['assessment_id'],
      assessmentName: json['assessment_name'],
      assessmentDetails: json['assessment_details'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      typeTwoDetails: json['type_two_details'],
      userName: json['user_name'],
      userDetails: json['user_details'],
      assessmentDetailsParsed: List<AssessmentDetailsParsed>.from(
          json['assessment_details_parsed'].map((x) => AssessmentDetailsParsed.fromJson(x))
      ),
      totalScore: json['total_score'],
      level: json['level'],
      suggestion: json['suggestion'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'child_id': childId,
      'child_name': childName,
      'assessment_id': assessmentId,
      'assessment_name': assessmentName,
      'assessment_details': assessmentDetails,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'type_two_details': typeTwoDetails,
      'user_name': userName,
      'user_details': userDetails,
      'assessment_details_parsed': assessmentDetailsParsed.map((x) => x.toJson()).toList(),
      'total_score': totalScore,
      'level': level,
      'suggestion': suggestion,
    };
  }
}

class AssessmentDetailsParsed {
  final int titleId;
  final String titleName;
  final List<Question> questions;

  AssessmentDetailsParsed({
    required this.titleId,
    required this.titleName,
    required this.questions,
  });

  factory AssessmentDetailsParsed.fromJson(Map<String, dynamic> json) {
    return AssessmentDetailsParsed(
      titleId: json['title_id'],
      titleName: json['title_name'],
      questions: List<Question>.from(json['questions'].map((x) => Question.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title_id': titleId,
      'title_name': titleName,
      'questions': questions.map((x) => x.toJson()).toList(),
    };
  }
}

class Question {
  final int questionId;
  final int answer;
  final String questionText;
  final String answerText;

  Question({
    required this.questionId,
    required this.answer,
    required this.questionText,
    required this.answerText,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      questionId: json['question_id'],
      answer: json['answer'],
      questionText: json['question_text'],
      answerText: json['answer_text'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question_id': questionId,
      'answer': answer,
      'question_text': questionText,
      'answer_text': answerText,
    };
  }
}
