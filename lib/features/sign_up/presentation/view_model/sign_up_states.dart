// lib/features/sign_up/presentation/view_model/sign_up_states.dart

import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/sign_up/domain/entity/user_entity.dart';

class SignUpStates {
  final BaseState<UserEntity>? signUpState;
  final bool isPasswordObscure;
  final bool isConfirmPasswordObscure;
  final bool isButtonEnabled;

  SignUpStates({
    this.signUpState,
    this.isPasswordObscure = true,
    this.isConfirmPasswordObscure = true,
    this.isButtonEnabled = false,
  });

  SignUpStates copyWith({
    BaseState<UserEntity>? signUpState,
    bool? isPasswordObscure,
    bool? isConfirmPasswordObscure,
    bool? isButtonEnabled,
  }) {
    return SignUpStates(
      signUpState: signUpState ?? this.signUpState,
      isPasswordObscure: isPasswordObscure ?? this.isPasswordObscure,
      isConfirmPasswordObscure:
          isConfirmPasswordObscure ?? this.isConfirmPasswordObscure,
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
    );
  }
}
