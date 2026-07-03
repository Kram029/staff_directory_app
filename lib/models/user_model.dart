// lib/models/user_model.dart
//
// UserModel converts the raw JSON returned by the API into a
// strongly-typed Dart object so the rest of the app can use
// user.name / user.email / user.phone instead of repeatedly
// writing json['name'], json['email'], etc.

class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String website;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
  });

  /// Builds a UserModel from a single JSON object returned by
  /// https://jsonplaceholder.typicode.com/users
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String? ?? '',
      website: json['website'] as String? ?? '',
    );
  }
}
