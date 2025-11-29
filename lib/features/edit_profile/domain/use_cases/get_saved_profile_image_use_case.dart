import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/domain/repo/profile_image_repo_contract.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSavedProfileImageUseCase {
  final ProfileImageRepoContract _repo;

  GetSavedProfileImageUseCase(this._repo);

  Future<BaseResponse<String>> call(String userId) async {
    return await _repo.getSavedImage(userId);
  }
}
