class Child {
  final int id;
  final int userId;
  final String name;
  final String dob;
  final String gender;
  final String gradeClass;
  final String school;
  final String address;
  final String city;
  final String state;
  final String country;
  final int pincode;
  final String status;
  final String? createdBy;
  final String createdAt;
  final String? updatedBy;
  final String? updatedAt;
  final String userName;

  Child({
    required this.id,
    required this.userId,
    required this.name,
    required this.dob,
    required this.gender,
    required this.gradeClass,
    required this.school,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.pincode,
    required this.status,
    required this.createdBy,
    required this.createdAt,
    required this.updatedBy,
    required this.updatedAt,
    required this.userName,
  });

  factory Child.fromJson(Map<String, dynamic> json) {
    return Child(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      name: json['name'] ?? "",
      dob: json['dob'] ?? "",
      gender: json['gender'] ?? "",
      gradeClass: json['grade_class'] ?? "",
      school: json['school'] ?? "",
      address: json['address'] ?? "",
      city: json['city'] ?? "",
      state: json['state'] ?? "",
      country: json['country'] ?? "",
      pincode: json['pincode'] ?? 0,
      status: json['status']?.toString() ?? "",
      createdBy: json['created_by'],
      createdAt: json['created_at'] ?? "",
      updatedBy: json['updated_by'],
      updatedAt: json['updated_at'],
      userName: json['user_name'] ?? "",
    );
  }
}
