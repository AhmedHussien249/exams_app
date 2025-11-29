import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/edit_profile/domain/entities/change_password_entity.dart';

class ChangePasswordStates {
  BaseState<ChangePasswordEntity>? changePassword;

  ChangePasswordStates({this.changePassword});

  ChangePasswordStates copyWith({
    BaseState<ChangePasswordEntity>? changePassword,
  }) {
    return ChangePasswordStates(
      changePassword: changePassword ?? this.changePassword,
    );
  }
}
