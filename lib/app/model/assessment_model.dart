class Assessment {
  final String assessmentId;
  final List<AssessmentTitle> titles;

  Assessment({
    required this.assessmentId,
    required this.titles,
  });

  factory Assessment.fromJson(List<dynamic> data) {
    return Assessment(
      assessmentId: data.first['assessment_id'].toString(),
      titles: data.map((e) => AssessmentTitle.fromJson(e)).toList(),
    );
  }
}

class AssessmentTitle {
  final String titleId;
  final String titleName;
  final int sequence;
  final List<Question> questions;

  AssessmentTitle({
    required this.titleId,
    required this.titleName,
    required this.sequence,
    required this.questions,
  });

  factory AssessmentTitle.fromJson(Map<String, dynamic> json) {
    return AssessmentTitle(
      titleId: json['title_id'].toString(),
      titleName: json['title_name'] ?? "",
      sequence: json['sequence'] ?? 0,
      questions: (json['questions'] as List)
          .map((q) => Question.fromJson(q))
          .toList(),
    );
  }
}

class Question {
  final String id;
  final String question;

  Question({
    required this.id,
    required this.question,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'].toString(),
      question: json['question'] ?? "",
    );
  }
}
