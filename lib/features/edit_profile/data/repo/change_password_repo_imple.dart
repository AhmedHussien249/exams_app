import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/data/data_source/change_password_remote_data_source_contract.dart';
import 'package:exams_app/features/edit_profile/data/models/chang_password_request/chang_password_request.dart';
import 'package:exams_app/features/edit_profile/data/models/change_password_response/change_password_response.dart';
import 'package:exams_app/features/edit_profile/domain/entities/change_password_entity.dart';
import 'package:exams_app/features/edit_profile/domain/repo/change_password_repo_contract.dart';
import 'package:injectable/injectable.dart';
@Injectable(as:ChangePasswordRepoContract )
class ChangePasswordRepoImple implements ChangePasswordRepoContract {
final ChangePasswordRemoteDataSourceContract _dataSourceContract;

  ChangePasswordRepoImple(this._dataSourceContract);
  @override
  Future<BaseResponse<ChangePasswordEntity>> changePassword(ChangePasswordRequest request) async{
    final response = await _dataSourceContract.changePassword(request);

    return switch (response) {
      SuccessResponse<ChangePasswordResponse>() => SuccessResponse(
        data: response.data.toDomain(),
      ),
      ErrorResponse<ChangePasswordResponse>() => ErrorResponse(
        errorMessage: response.errorMessage,
      ),
    };
  }


  
  }
