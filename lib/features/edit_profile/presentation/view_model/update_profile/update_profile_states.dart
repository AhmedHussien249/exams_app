import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/edit_profile/domain/entities/update_profile_entity.dart';

class UpdateProfileStates {
  BaseState<UpdateProfileEntity>? updateProfile;

  UpdateProfileStates({this.updateProfile});

  UpdateProfileStates copyWith({
    BaseState<UpdateProfileEntity>? updateProfile,
  }) {
    return UpdateProfileStates(
      updateProfile: updateProfile ?? this.updateProfile,
    );
  }
}
