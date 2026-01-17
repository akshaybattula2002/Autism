class Campaign {
  final int id;
  final int userId;
  final String title;
  final String description;
  final String status;
  final String createdAt;
  final String? image;
  final String? video;
  final String details;
  final List<String>? reports;
  final String? ngoName;
  final String? createdBy;
  final String? updatedBy;
  final String? updatedAt;
  final int campaignTypeId;

  Campaign({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.status,
    required this.createdAt,
    this.image,
    this.video,
    required this.details,
    this.reports,
    this.ngoName,
    this.createdBy,
    this.updatedBy,
    this.updatedAt,
    required this.campaignTypeId,
  });

  /// CLEAN DUPLICATED IMAGE URL
  static String? _cleanUrl(dynamic url) {
    if (url == null) return null;

    String path = url.toString().trim();

    // Case: broken API returns:  fullURL/fullURL
    // We always take the LAST occurrence of http
    int lastHttp = path.lastIndexOf("http");
    if (lastHttp > 0) {
      path = path.substring(lastHttp);
    }

    return path;
  }

  factory Campaign.fromJson(Map<String, dynamic> json) {
    return Campaign(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      title: json['campaign_title'] ?? "",
      description: json['text'] ?? "",
      status: json['status'] ?? "",
      createdAt: json['created_at'] ?? "",
      image: _cleanUrl(json['image']),
      video: _cleanUrl(json['video']),
      details: json['details'] ?? "",
      reports: json['reports'] != null ? List<String>.from(json['reports']) : null,
      ngoName: json['ngo_name'],
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
      updatedAt: json['updated_at'],
      campaignTypeId: json['campaign_type_id'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'campaign_title': title,
      'text': description,
      'status': status,
      'created_at': createdAt,
      'image': image,
      'video': video,
      'details': details,
      'reports': reports,
      'ngo_name': ngoName,
      'created_by': createdBy,
      'updated_by': updatedBy,
      'updated_at': updatedAt,
      'campaign_type_id': campaignTypeId,
    };
  }
}
