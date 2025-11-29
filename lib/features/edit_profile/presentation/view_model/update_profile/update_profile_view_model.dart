import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/edit_profile/data/models/update_profile_request/update_profile_request.dart';
import 'package:exams_app/features/edit_profile/domain/entities/update_profile_entity.dart';
import 'package:exams_app/features/edit_profile/domain/use_cases/update_profile_use_case.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/update_profile/update_profile_events.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/update_profile/update_profile_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateProfileViewModel extends Cubit<UpdateProfileStates> {
  final UpdateProfileUseCase _useCase;

  UpdateProfileViewModel(this._useCase) : super(UpdateProfileStates());

  void doIntent(UpdateProfileEvents event) {
    switch (event) {
      case UpdateProfileEvent():
        _updateProfile(event);
    }
  }

  Future<void> _updateProfile(UpdateProfileEvent event) async {
    try {
      emit(
        state.copyWith(
          updateProfile: BaseState<UpdateProfileEntity>(isLoading: true),
        ),
      );

      final request = UpdateProfileRequest(
        username: event.username,
        firstName: event.firstName,
        lastName: event.lastName,
        email: event.email,
        phone: event.phone,
      );

      final response = await _useCase.call(request);

      switch (response) {
        case SuccessResponse<UpdateProfileEntity>():
          emit(
            state.copyWith(
              updateProfile: BaseState<UpdateProfileEntity>(
                isLoading: false,
                data: response.data,
              ),
            ),
          );
        case ErrorResponse<UpdateProfileEntity>():
          emit(
            state.copyWith(
              updateProfile: BaseState<UpdateProfileEntity>(
                isLoading: false,
                errorMessage: response.errorMessage,
              ),
            ),
          );
      }
    } on Exception catch (e) {
      emit(
        state.copyWith(
          updateProfile: BaseState<UpdateProfileEntity>(
            isLoading: false,
            errorMessage: e.toString(),
          ),
        ),
      );
    }
  }
}
