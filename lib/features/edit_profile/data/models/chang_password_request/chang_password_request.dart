import 'package:json_annotation/json_annotation.dart';

part 'chang_password_request.g.dart';

@JsonSerializable()
class ChangePasswordRequest {
  String? oldPassword;
  String? password;
  String? rePassword;

  ChangePasswordRequest({this.oldPassword, this.password, this.rePassword});

  factory ChangePasswordRequest.fromJson(Map<String, dynamic> json) {
    return _$ChangePasswordRequestFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ChangePasswordRequestToJson(this);
}
