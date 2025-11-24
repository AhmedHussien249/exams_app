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
  final bool isButtonEnabled;

  final String? currentEmail;

  BaseState<ForgetPasswordEntity>? resendCodeState;

  ForgetPasswordStates({
    this.forgetPasswordState,
    this.verifyResetCodeState,
    this.resetPasswordState,
    this.resendCodeState,
    this.isNewPasswordObscure = true,
    this.isConfirmPasswordObscure = true,
    this.isButtonEnabled = false,
    this.currentEmail,
  });
  ForgetPasswordStates copyWith({
    BaseState<ForgetPasswordEntity>? forgetPasswordState,
    BaseState<VerifyResetCodeEntity>? verifyResetCodeState,
    BaseState<ResetPasswordEntity>? resetPasswordState,
    BaseState<ForgetPasswordEntity>? resendCodeState,
    bool? isNewPasswordObscure,
    bool? isConfirmPasswordObscure,
    bool? isButtonEnabled,
    String? currentEmail,
  }) {
    return ForgetPasswordStates(
      forgetPasswordState: forgetPasswordState ?? this.forgetPasswordState,
      verifyResetCodeState: verifyResetCodeState ?? this.verifyResetCodeState,
      resetPasswordState: resetPasswordState ?? this.resetPasswordState,
      resendCodeState: resendCodeState ?? this.resendCodeState,
      isNewPasswordObscure: isNewPasswordObscure ?? this.isNewPasswordObscure,
      isConfirmPasswordObscure:
          isConfirmPasswordObscure ?? this.isConfirmPasswordObscure,
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
      currentEmail: currentEmail ?? this.currentEmail,
    );
  }
}
