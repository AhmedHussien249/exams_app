import 'package:exams_app/features/edit_profile/data/models/user_info_response/user.dart';
import 'package:exams_app/features/edit_profile/domain/entities/update_profile_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_profile_response.g.dart';

@JsonSerializable()
class UpdateProfileResponse {
  String? message;
  User? user;

  UpdateProfileResponse({this.message, this.user});

  factory UpdateProfileResponse.fromJson(Map<String, dynamic> json) {
    return _$UpdateProfileResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$UpdateProfileResponseToJson(this);

  UpdateProfileEntity toDomain() =>
      UpdateProfileEntity(message: message ?? "", userInfo: user?.toDomain());
}
