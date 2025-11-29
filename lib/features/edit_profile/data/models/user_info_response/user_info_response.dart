import 'package:json_annotation/json_annotation.dart';

import 'user.dart';

part 'user_info_response.g.dart';

@JsonSerializable()
class UserInfoResponse {
  String? message;
  User? user;

  UserInfoResponse({this.message, this.user});

  factory UserInfoResponse.fromJson(Map<String, dynamic> json) {
    return _$UserInfoResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$UserInfoResponseToJson(this);
}
