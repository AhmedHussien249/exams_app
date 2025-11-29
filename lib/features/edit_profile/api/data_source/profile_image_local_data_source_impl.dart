import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/edit_profile/data/data_source/profile_image_local_data_source_contract.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileImageLocalDataSourceContract)
class ProfileImageLocalDataSourceImpl
    implements ProfileImageLocalDataSourceContract {
  final AppPreferences _appPreferences;
  final ImagePicker _picker = ImagePicker();

  ProfileImageLocalDataSourceImpl(this._appPreferences);

  @override
  Future<BaseResponse<String>> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        return SuccessResponse(data: image.path);
      } else {
        return ErrorResponse(errorMessage: "No image selected");
      }
    } catch (e) {
      return ErrorResponse(errorMessage: e.toString());
    }
  }

  @override
  Future<BaseResponse<String>> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        return SuccessResponse(data: image.path);
      } else {
        return ErrorResponse(errorMessage: "No image selected");
      }
    } catch (e) {
      return ErrorResponse(errorMessage: e.toString());
    }
  }

  @override
  Future<BaseResponse<String>> getSavedImage(String userId) async {
    try {
      final String? path = _appPreferences.getProfileImage(userId);
      if (path != null) {
        return SuccessResponse(data: path);
      } else {
        return ErrorResponse(errorMessage: "No saved image found");
      }
    } catch (e) {
      return ErrorResponse(errorMessage: e.toString());
    }
  }
}
