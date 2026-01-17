class Guardian {
  final int id;
  final int userId;
  final int parentId;
  final String email;
  final String phone;
  final String address;
  final String city;
  final String state;
  final String country;
  final int pincode;
  final String gender;
  final String profession;
  final String aadhaarImage;
  final String aadhaarImagePath;
  final String userName;
  final int status;
  final String createdAt;
  final String updatedAt;

  Guardian({
    required this.id,
    required this.userId,
    required this.parentId,
    required this.email,
    required this.phone,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.pincode,
    required this.gender,
    required this.profession,
    required this.aadhaarImage,
    required this.aadhaarImagePath,
    required this.userName,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Guardian.fromJson(Map<String, dynamic> json) {
    return Guardian(
      id: json['id'] ?? 0,  // Default to 0 if null
      userId: json['user_id'] ?? 0,  // Default to 0 if null
      parentId: json['parent_id'] ?? 0,  // Default to 0 if null
      email: json['email'] ?? '',
      phone: json['phone']?.toString() ?? '',  // Ensure phone is a string, default to empty if null
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      pincode: json['pincode'] ?? 0,  // Default to 0 if null
      gender: json['gender'] ?? '',
      profession: json['profession'] ?? '',
      aadhaarImage: json['aadhaar_image'] ?? '',
      aadhaarImagePath: json['aadhaar_image_path'] ?? '',
      userName: json['user_name'] ?? '',
      status: json['status'] ?? 0,  // Default to 0 if null
      createdAt: json['created_at'] ?? '',  // Default to empty if null
      updatedAt: json['updated_at'] ?? '',  // Default to empty if null
    );
  }
}
