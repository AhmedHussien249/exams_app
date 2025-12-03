import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/api/data_source/logout_remote_data_source.dart';
import 'package:exams_app/features/edit_profile/data/models/logout_response/logout_response.dart';
import 'package:exams_app/features/edit_profile/domain/entities/logout_entity.dart';
import 'package:exams_app/features/edit_profile/domain/repo/logout_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LogoutRepoContract)
class LogoutRepoImpl implements LogoutRepoContract {
  final LogoutRemoteDataSource _dataSource;

  LogoutRepoImpl(this._dataSource);

  @override
  Future<BaseResponse<LogoutEntity>> logout() async {
    final response = await _dataSource.logout();

    return switch (response) {
      SuccessResponse<LogoutResponse>() => SuccessResponse(
          data: response.data.toDomain(),
        ),
      ErrorResponse<LogoutResponse>() => ErrorResponse(
          errorMessage: response.errorMessage,
        ),
    };
  }
}
