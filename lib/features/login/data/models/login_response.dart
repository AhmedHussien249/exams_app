import 'package:exams_app/features/login/domain/entity/user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'login_response.g.dart'; // <-- التعديل الأول والأساسي هنا

@JsonSerializable(explicitToJson: true) // <-- التعديل التاني (مُستحسن)
class LoginResponse {
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "token")
  String? token;
  @JsonKey(name: "user")
  User? user;

  LoginResponse({
    this.message,
    this.token,
    this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}

@JsonSerializable() // مش محتاج explicitToJson هنا لأنه لا يحتوي كائنات مُركبة
class User {
  @JsonKey(name: "_id")
  String? id;
  @JsonKey(name: "username")
  String? username;
  @JsonKey(name: "firstName")
  String? firstName;
  @JsonKey(name: "lastName")
  String? lastName;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "role")
  String? role;
  @JsonKey(name: "isVerified")
  bool? isVerified;
  @JsonKey(name: "createdAt")
  DateTime? createdAt; // json_serializable بيعرف يتعامل مع DateTime لو جاية كـ String (ISO 8601)

  User({
    this.id,
    this.username,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.role,
    this.isVerified,
    this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);

  // Added toDomain method for consistency
  UserEntity toDomain() {
    return UserEntity(
      username: username ?? '',
      firstName: firstName ?? '',
      lastName: lastName ?? '',
      email: email ?? '',
      phone: phone ?? '',
      role: role ?? '',
      isVerified: isVerified ?? false,
      id: id ?? '',
      createdAt: createdAt ?? DateTime.now(),
    );
  }
}