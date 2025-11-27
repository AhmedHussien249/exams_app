import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/forget_password/Domain/entities/forget_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/entities/reset_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/entities/verifiy_reset_code_entity.dart';

class ForgetPasswordStates {
  BaseState<ForgetPasswordEntity>? forgetPasswordState;
  BaseState<VerifyResetCodeEntity>? verifyResetCodeState;
  BaseState<ResetPasswordEntity>? resetPasswordState;

  final bool isNewPasswordObscure;
  final bool isConfirmPasswordObscure;
  final bool isEmailValid;
  final bool isCodeValid;
  final bool isPasswordValid;

  final String? currentEmail;

  ForgetPasswordStates({
    this.forgetPasswordState,
    this.verifyResetCodeState,
    this.resetPasswordState,
    this.isNewPasswordObscure = true,
    this.isConfirmPasswordObscure = true,
    this.isEmailValid = false,
    this.isCodeValid = false,
    this.isPasswordValid = false,
    this.currentEmail,
  });
  ForgetPasswordStates copyWith({
    BaseState<ForgetPasswordEntity>? forgetPasswordState,
    BaseState<VerifyResetCodeEntity>? verifyResetCodeState,
    BaseState<ResetPasswordEntity>? resetPasswordState,
    bool? isNewPasswordObscure,
    bool? isConfirmPasswordObscure,
    bool? isEmailValid,
    bool? isCodeValid,
    bool? isPasswordValid,
    String? currentEmail,
  }) {
    return ForgetPasswordStates(
      forgetPasswordState: forgetPasswordState ?? this.forgetPasswordState,
      verifyResetCodeState: verifyResetCodeState ?? this.verifyResetCodeState,
      resetPasswordState: resetPasswordState ?? this.resetPasswordState,
      isNewPasswordObscure: isNewPasswordObscure ?? this.isNewPasswordObscure,
      isConfirmPasswordObscure:
          isConfirmPasswordObscure ?? this.isConfirmPasswordObscure,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isCodeValid: isCodeValid ?? this.isCodeValid,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      currentEmail: currentEmail ?? this.currentEmail,
    );
  }
}
