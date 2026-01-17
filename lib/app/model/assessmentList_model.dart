class AssessmentItem {
  final int id;
  final String name;
  final String status;
  final int createdBy;
  final String createdAt;
  final int? updatedBy;
  final String? updatedAt;

  AssessmentItem({
    required this.id,
    required this.name,
    required this.status,
    required this.createdBy,
    required this.createdAt,
    this.updatedBy,
    this.updatedAt,
  });

  factory AssessmentItem.fromJson(Map<String, dynamic> json) {
    return AssessmentItem(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      status: json['status'] ?? "0",
      createdBy: json['created_by'] ?? 0,
      createdAt: json['created_at'] ?? "",
      updatedBy: json['updated_by'],
      updatedAt: json['updated_at'],
    );
  }
}

class AssessmentListResponse {
  final String status;
  final String message;
  final List<AssessmentItem> data;
  final int totalCount;

  AssessmentListResponse({
    required this.status,
    required this.message,
    required this.data,
    required this.totalCount,
  });

  factory AssessmentListResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> dataList = json['data'] ?? [];
    return AssessmentListResponse(
      status: json['status'] ?? "",
      message: json['message'] ?? "",
      data: dataList
          .map((e) => AssessmentItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCount: json['total_count'] ?? 0,
    );
  }
}
