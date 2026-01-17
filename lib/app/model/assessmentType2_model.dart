class AssessmentType2 {
  final String assessmentId;
  final List<AssessmentTitleType2> titles;

  AssessmentType2({
    required this.assessmentId,
    required this.titles,
  });

  // Factory constructor to create AssessmentType2 from a list of titles
  factory AssessmentType2.fromTitles({
    required String assessmentId,
    required List<AssessmentTitleType2> titles,
  }) {
    return AssessmentType2(
      assessmentId: assessmentId,
      titles: titles,
    );
  }

  // If your API returns a wrapper object with assessment_id at root
  factory AssessmentType2.fromJson(Map<String, dynamic> json) {
    var titlesJson = json['titles'] as List<dynamic>? ?? [];
    List<AssessmentTitleType2> titles = titlesJson
        .map((item) => AssessmentTitleType2.fromJson(item))
        .toList();

    return AssessmentType2(
      assessmentId: json['assessment_id']?.toString() ?? "",
      titles: titles,
    );
  }
}

class AssessmentTitleType2 {
  final String titleId;
  final String titleName;
  final String assessmentId;
  final List<AssessmentQuestionType2> questions;

  AssessmentTitleType2({
    required this.titleId,
    required this.titleName,
    required this.assessmentId,
    required this.questions,
  });

  factory AssessmentTitleType2.fromJson(Map<String, dynamic> json) {
    var questionsJson = json['questions'] as List<dynamic>? ?? [];
    List<AssessmentQuestionType2> questions = questionsJson
        .map((item) => AssessmentQuestionType2.fromJson(item))
        .toList();

    return AssessmentTitleType2(
      titleId: json['title_id']?.toString() ?? "",
      titleName: json['title_name'] ?? "",
      assessmentId: json['assessment_id']?.toString() ?? "",
      questions: questions,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title_id': titleId,
      'title_name': titleName,
      'assessment_id': assessmentId,
      'questions': questions.map((q) => q.toJson()).toList(),
    };
  }
}

class AssessmentQuestionType2 {
  final String id;
  final String question;
  final String type;
  final String parentId;
  final String sequence;
  final String age;

  AssessmentQuestionType2({
    required this.id,
    required this.question,
    required this.type,
    required this.parentId,
    required this.sequence,
    required this.age,
  });

  factory AssessmentQuestionType2.fromJson(Map<String, dynamic> json) {
    return AssessmentQuestionType2(
      id: json['id']?.toString() ?? "",
      question: json['question'] ?? "",
      type: json['type'] ?? "",
      parentId: json['parant']?.toString() ?? "",
      sequence: json['sequence']?.toString() ?? "",
      age: json['age'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'type': type,
      'parant': parentId,
      'sequence': sequence,
      'age': age,
    };
  }
}