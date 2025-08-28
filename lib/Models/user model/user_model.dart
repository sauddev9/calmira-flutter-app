class UserModel {
  int? id;
  String? username;
  String? email;
  int? role;
  DateTime? createdAt;
  DateTime? updatedAt;

  UserModel({
    this.id,
    this.username,
    this.email,
    this.role,
    this.createdAt,
    this.updatedAt,
  });

  /// Factory constructor to create empty UserModel
  factory UserModel.empty() {
    return UserModel(
      id: 0,
      username: '',
      email: '',
      role: 10,
      createdAt: null,
      updatedAt: null,
    );
  }

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    username = json['username'] ?? '';
    email = json['email'] ?? '';
    role = json['role'] ?? 10;
    createdAt = json['created_at'] != null
        ? DateTime.tryParse(json['created_at'].toString())
        : null;
    updatedAt = json['updated_at'] != null
        ? DateTime.tryParse(json['updated_at'].toString())
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['username'] = username;
    data['email'] = email;
    data['role'] = role;
    data['created_at'] = createdAt?.toIso8601String();
    data['updated_at'] = updatedAt?.toIso8601String();
    return data;
  }
}
