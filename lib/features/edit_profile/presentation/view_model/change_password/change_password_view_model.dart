import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/edit_profile/data/models/chang_password_request/chang_password_request.dart';
import 'package:exams_app/features/edit_profile/domain/entities/change_password_entity.dart';
import 'package:exams_app/features/edit_profile/domain/use_cases/change_password_use_case.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/change_password/change_password_events.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/change_password/change_password_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordViewModel extends Cubit<ChangePasswordStates> {
  final ChangePasswordUseCase _useCase;

  ChangePasswordViewModel(this._useCase) : super(ChangePasswordStates());

  void doIntent(ChangePasswordEvents event) {
    switch (event) {
      case ChangePasswordEvent():
        _changePassword(event);
    }
  }

  Future<void> _changePassword(ChangePasswordEvent event) async {
    try {
      emit(
        state.copyWith(
          changePassword: BaseState<ChangePasswordEntity>(isLoading: true),
        ),
      );

      final request = ChangePasswordRequest(
        oldPassword: event.oldPassword,
        password: event.newPassword,
        rePassword: event.confirmPassword,
      );

      final response = await _useCase.call(request);

      switch (response) {
        case SuccessResponse<ChangePasswordEntity>():
          emit(
            state.copyWith(
              changePassword: BaseState<ChangePasswordEntity>(
                isLoading: false,
                data: response.data,
              ),
            ),
          );
        case ErrorResponse<ChangePasswordEntity>():
          emit(
            state.copyWith(
              changePassword: BaseState<ChangePasswordEntity>(
                isLoading: false,
                errorMessage: response.errorMessage,
              ),
            ),
          );
      }
    } on Exception catch (e) {
      emit(
        state.copyWith(
          changePassword: BaseState<ChangePasswordEntity>(
            isLoading: false,
            errorMessage: e.toString(),
          ),
        ),
      );
    }
  }
}
