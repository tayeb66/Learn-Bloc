
class UserModel {
  final int id;
  final String name;
  final String email;

  UserModel({this.id = 0, this.name = "", this.email = ""});

  // A factory constructor to convert raw Map JSON data into a Dart object
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}