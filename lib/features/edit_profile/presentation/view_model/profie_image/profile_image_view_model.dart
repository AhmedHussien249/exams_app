import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/edit_profile/domain/use_cases/get_saved_profile_image_use_case.dart';
import 'package:exams_app/features/edit_profile/domain/use_cases/pick_profile_image_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

part 'profile_image_events.dart';
part 'profile_image_states.dart';

@injectable
class ProfileImageViewModel extends Cubit<ProfileImageStates> {
  final PickProfileImageUseCase _pickImageUseCase;
  final GetSavedProfileImageUseCase _getSavedImageUseCase;

  ProfileImageViewModel(this._pickImageUseCase, this._getSavedImageUseCase)
    : super(ProfileImageStates.initial());

  void doIntent(ProfileImageEvents event) {
    switch (event) {
      case PickImageEvent():
        _pickImage(event.source, event.userId);
        break;
      case LoadSavedImageEvent():
        _loadSavedImage(event.userId);
        break;
    }
  }

  Future<void> _pickImage(ImageSource source, String userId) async {
    emit(state.copyWith(profileImageState: BaseState(isLoading: true)));
    final result = await _pickImageUseCase(source, userId);
    if (result is SuccessResponse<String>) {
      emit(state.copyWith(profileImageState: BaseState(data: result.data)));
    } else if (result is ErrorResponse<String>) {
      emit(
        state.copyWith(
          profileImageState: BaseState(errorMessage: result.errorMessage),
        ),
      );
    }
  }

  Future<void> _loadSavedImage(String userId) async {
    emit(state.copyWith(profileImageState: BaseState(isLoading: true)));
    final result = await _getSavedImageUseCase(userId);
    if (result is SuccessResponse<String>) {
      emit(state.copyWith(profileImageState: BaseState(data: result.data)));
    } else if (result is ErrorResponse<String>) {
      emit(
        state.copyWith(
          profileImageState: BaseState(errorMessage: result.errorMessage),
        ),
      );
    }
  }
}
