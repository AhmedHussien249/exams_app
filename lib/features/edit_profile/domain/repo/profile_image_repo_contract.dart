import 'package:exams_app/config/base_response/base_response.dart';
import 'package:image_picker/image_picker.dart';

abstract class ProfileImageRepoContract {
  Future<BaseResponse<String>> pickImage(ImageSource source, String userId);
  Future<BaseResponse<String>> getSavedImage(String userId);
}
