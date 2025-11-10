class Contact {
  final int id;
  final int appUserId;
  final String name;
  final String? gender;
  final String? profession;
  final String? email;
  final String? phone;
  final String? insta;
  final String? fb;
  final String? x;
  final String? linkedin;
  final int? status;
  final String? createdAt;
  final String? updatedAt;

  Contact({
    required this.id,
    required this.appUserId,
    required this.name,
    this.gender,
    this.profession,
    this.email,
    this.phone,
    this.insta,
    this.fb,
    this.x,
    this.linkedin,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      id: json['id'],
      appUserId: json['app_user_id'],
      name: json['name'] ?? '',
      gender: json['gender'],
      profession: json['profession'],
      email: json['email'],
      phone: json['phone']?.toString(),
      insta: json['insta'],
      fb: json['fb'],
      x: json['x'],
      linkedin: json['in'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  @override
  String toString() {
    return 'Contact(id: $id, name: $name, email: $email, phone: $phone, profession: $profession, gender: $gender)';
  }
}
