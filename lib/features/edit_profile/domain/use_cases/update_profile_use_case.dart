import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/data/models/update_profile_request/update_profile_request.dart';
import 'package:exams_app/features/edit_profile/domain/entities/update_profile_entity.dart';
import 'package:exams_app/features/edit_profile/domain/repo/update_profile_repo_contract.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateProfileUseCase {
  final UpdateProfileRepoContract _updateProfileRepoContract;

  UpdateProfileUseCase(this._updateProfileRepoContract);

  Future<BaseResponse<UpdateProfileEntity>> call(UpdateProfileRequest request) {
    return _updateProfileRepoContract.updateProfile(request);
  }
}
