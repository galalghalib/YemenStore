class UserModel {
  String name;
  String email;
  String? profileImageUrl;

  UserModel({
    required this.name,
    required this.email,
    this.profileImageUrl,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? profileImageUrl,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'profileImageUrl': profileImageUrl,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        name: json['name'],
        email: json['email'],
        profileImageUrl: json['profileImageUrl'],
      );
}