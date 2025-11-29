import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/data/models/chang_password_request/chang_password_request.dart';
import 'package:exams_app/features/edit_profile/domain/entities/change_password_entity.dart';
import 'package:exams_app/features/edit_profile/domain/repo/change_password_repo_contract.dart';
import 'package:injectable/injectable.dart';
@injectable
class ChangePasswordUseCase {
  final ChangePasswordRepoContract _changePasswordRepoContract;

  ChangePasswordUseCase(this._changePasswordRepoContract);
  Future<BaseResponse<ChangePasswordEntity>> call(ChangePasswordRequest request)
  {
return _changePasswordRepoContract.changePassword(request);
  }

}