import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/edit_profile/domain/entities/user_info_entity.dart';
import 'package:exams_app/features/edit_profile/domain/use_cases/get_user_info_use_case.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/get_user_info/get_user_info_events.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/get_user_info/get_user_info_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetUserInfoViewModel extends Cubit<GetUserInfoStates> {
  final GetUserInfoUseCase _useCase;

  GetUserInfoViewModel(this._useCase) : super(GetUserInfoStates());
  void doIntent(UserInfoEvents event) {
    switch (event) {
      case GetUserInfoEvent():
        _getUserInfo(event);
    }
  }

  Future<void> _getUserInfo(GetUserInfoEvent event) async {
    try {
      emit(
        state.copyWith(getUserInfo: BaseState<UserInfoEntity>(isLoading: true)),
      );
      final response = await _useCase.call();
      switch (response) {
        case SuccessResponse<UserInfoEntity>():
          emit(
            state.copyWith(
              getUserInfo: BaseState<UserInfoEntity>(
                isLoading: false,
                data: response.data,
              ),
            ),
          );
        case ErrorResponse<UserInfoEntity>():
          emit(
            state.copyWith(
              getUserInfo: BaseState<UserInfoEntity>(
                isLoading: false,
                errorMessage: response.errorMessage,
              ),
            ),
          );
      }
    } on Exception catch (e) {
      emit(
        state.copyWith(
          getUserInfo: BaseState<UserInfoEntity>(
            isLoading: false,
            errorMessage: e.toString(),
          ),
        ),
      );
    }
  }
}
