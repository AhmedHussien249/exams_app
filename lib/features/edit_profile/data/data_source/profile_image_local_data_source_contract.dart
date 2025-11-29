import 'package:exams_app/config/base_response/base_response.dart';

abstract class ProfileImageLocalDataSourceContract {
  Future<BaseResponse<String>> pickImageFromGallery();
  Future<BaseResponse<String>> pickImageFromCamera();
  Future<BaseResponse<String>> getSavedImage(String userId);
}
