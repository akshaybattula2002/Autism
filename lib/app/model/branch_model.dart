// branch_model.dart

class BranchListResponse {
  List<Branch> lists;
  int totalCount;
  int limit;
  String status;
  String message;

  BranchListResponse({
    required this.lists,
    required this.totalCount,
    required this.limit,
    required this.status,
    required this.message,
  });

  factory BranchListResponse.fromJson(Map<String, dynamic> json) {
    return BranchListResponse(
      lists: (json['lists'] as List)
          .map((item) => Branch.fromJson(item))
          .toList(),
      totalCount: json['total_count'],
      limit: json['limit'],
      status: json['status'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lists': lists.map((branch) => branch.toJson()).toList(),
      'total_count': totalCount,
      'limit': limit,
      'status': status,
      'message': message,
    };
  }
}

class Branch {
  int id;
  int userId;
  String branchLocation;
  String url;
  String contactPerson;
  String branchEmail;
  String? branchMobile;
  String branchAddress;
  String country;
  String state;
  String pincode;
  String latLog;
  String? status;
  String createdAt;
  String? updatedAt;
  String? createdBy;
  String? updatedBy;

  Branch({
    required this.id,
    required this.userId,
    required this.branchLocation,
    required this.url,
    required this.contactPerson,
    required this.branchEmail,
    this.branchMobile,
    required this.branchAddress,
    required this.country,
    required this.state,
    required this.pincode,
    required this.latLog,
    this.status,
    required this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.updatedBy,
  });

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      userId: json['user_id'],
      branchLocation: json['branch_location'],
      url: json['url'],
      contactPerson: json['contact_person'],
      branchEmail: json['branch_email'],
      branchMobile: json['branch_mobile'],
      branchAddress: json['branch_address'],
      country: json['country'],
      state: json['state'],
      pincode: json['pincode'],
      latLog: json['lat_log'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'branch_location': branchLocation,
      'url': url,
      'contact_person': contactPerson,
      'branch_email': branchEmail,
      'branch_mobile': branchMobile,
      'branch_address': branchAddress,
      'country': country,
      'state': state,
      'pincode': pincode,
      'lat_log': latLog,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'created_by': createdBy,
      'updated_by': updatedBy,
    };
  }
}
