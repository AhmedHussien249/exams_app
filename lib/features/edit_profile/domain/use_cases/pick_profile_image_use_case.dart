import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/domain/repo/profile_image_repo_contract.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

@injectable
class PickProfileImageUseCase {
  final ProfileImageRepoContract _repo;

  PickProfileImageUseCase(this._repo);

  Future<BaseResponse<String>> call(ImageSource source, String userId) async {
    return await _repo.pickImage(source, userId);
  }
}
