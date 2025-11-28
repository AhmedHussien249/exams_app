import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/data/models/update_profile_request/update_profile_request.dart';
import 'package:exams_app/features/edit_profile/domain/entities/update_profile_entity.dart';

abstract class UpdateProfileRepoContract {
  Future<BaseResponse<UpdateProfileEntity>> updateProfile(
    UpdateProfileRequest request,
  );
}
