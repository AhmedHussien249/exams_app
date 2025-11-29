import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/edit_profile/data/data_source/profile_image_local_data_source_contract.dart';
import 'package:exams_app/features/edit_profile/domain/repo/profile_image_repo_contract.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileImageRepoContract)
class ProfileImageRepoImpl implements ProfileImageRepoContract {
  final ProfileImageLocalDataSourceContract _localDataSource;
  final AppPreferences _appPreferences;

  ProfileImageRepoImpl(this._localDataSource, this._appPreferences);

  @override
  Future<BaseResponse<String>> pickImage(
    ImageSource source,
    String userId,
  ) async {
    final result = source == ImageSource.camera
        ? await _localDataSource.pickImageFromCamera()
        : await _localDataSource.pickImageFromGallery();

    if (result is SuccessResponse<String>) {
      await _appPreferences.setProfileImage(result.data, userId);
    }

    return result;
  }

  @override
  Future<BaseResponse<String>> getSavedImage(String userId) async {
    return await _localDataSource.getSavedImage(userId);
  }
}
