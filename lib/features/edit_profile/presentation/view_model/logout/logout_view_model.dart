import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/core/handle_error/handle_error.dart'; // تأكد من المسار
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/edit_profile/domain/entities/logout_entity.dart';
import 'package:exams_app/features/edit_profile/domain/use_cases/logout_use_case.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/logout/logout_events.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/logout/logout_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class LogoutViewModel extends Cubit<LogoutStates> {
  final LogoutUseCase _useCase;
  final AppPreferences _appPreferences;

  LogoutViewModel(this._useCase, this._appPreferences) : super(LogoutStates());

  void doIntent(LogoutEvents event) {
    switch (event) {
      case LogoutEvent():
        _logout();
    }
  }

  Future<void> _logout() async {
    try {
      emit(
        state.copyWith(
          logoutState: BaseState<LogoutEntity>(isLoading: true),
        ),
      );

      final response = await _useCase.call();

      switch (response) {
        case SuccessResponse<LogoutEntity>():
          await _appPreferences.clearAll();

          emit(
            state.copyWith(
              logoutState: BaseState<LogoutEntity>(
                isLoading: false,
                data: response.data,
              ),
            ),
          );
        case ErrorResponse<LogoutEntity>():
          emit(
            state.copyWith(
              logoutState: BaseState<LogoutEntity>(
                isLoading: false,
                errorMessage: response.errorMessage,
              ),
            ),
          );
      }
    } catch (e) {
      emit(
        state.copyWith(
          logoutState: BaseState<LogoutEntity>(
            isLoading: false,
            errorMessage: ErrorHandler.handleError(e),
          ),
        ),
      );
    }
  }
}
