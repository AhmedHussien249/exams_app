import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/data/data_source/update_profile_remote_data_source_contract.dart';
import 'package:exams_app/features/edit_profile/data/models/update_profile_request/update_profile_request.dart';
import 'package:exams_app/features/edit_profile/data/models/update_profile_response/update_profile_response.dart';
import 'package:exams_app/features/edit_profile/domain/entities/update_profile_entity.dart';
import 'package:exams_app/features/edit_profile/domain/repo/update_profile_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: UpdateProfileRepoContract)
class UpdateProfileRepoImple implements UpdateProfileRepoContract {
  final UpdateProfileRemoteDataSourceContract _dataSourceContract;

  UpdateProfileRepoImple(this._dataSourceContract);

  @override
  Future<BaseResponse<UpdateProfileEntity>> updateProfile(
    UpdateProfileRequest request,
  ) async {
    final response = await _dataSourceContract.updateProfile(request);

    return switch (response) {
      SuccessResponse<UpdateProfileResponse>() => SuccessResponse(
        data: response.data.toDomain(),
      ),
      ErrorResponse<UpdateProfileResponse>() => ErrorResponse(
        errorMessage: response.errorMessage,
      ),
    };
  }
}
