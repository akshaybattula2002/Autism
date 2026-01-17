class AssessmentResponse {
  final int id;
  final String childName;
  final String assessmentName;
  final String createdAtFormatted;
  final String userName;
  final int totalScore;
  final String level;
  final String suggestion;

  AssessmentResponse({
    required this.id,
    required this.childName,
    required this.assessmentName,
    required this.createdAtFormatted,
    required this.userName,
    required this.totalScore,
    required this.level,
    required this.suggestion,
  });

  factory AssessmentResponse.fromJson(Map<String, dynamic> json) {
    return AssessmentResponse(
      id: json['id'] ?? 0,
      childName: json['child_name'] ?? '',
      assessmentName: json['assessment_name'] ?? '',
      createdAtFormatted: json['created_at_formatted'] ?? '',
      userName: json['user_name'] ?? '',
      totalScore: json['total_score'] ?? 0,
      level: json['level'] ?? '',
      suggestion: json['suggestion'] ?? '',
    );
  }
}

class AssessmentListResponse {
  final List<AssessmentResponse> assessments;

  AssessmentListResponse({required this.assessments});

  factory AssessmentListResponse.fromJson(List<dynamic> jsonList) {
    List<AssessmentResponse> assessments = jsonList
        .map((item) => AssessmentResponse.fromJson(item))
        .toList();
    return AssessmentListResponse(assessments: assessments);
  }
}