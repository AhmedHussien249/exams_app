import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/forget_password/Domain/entities/forget_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/entities/reset_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/entities/verifiy_reset_code_entity.dart';
import 'package:exams_app/features/forget_password/Domain/use_cases/forget_password_use_case.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_events.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgetPasswordViewModel extends Cubit<ForgetPasswordStates> {
  final ForgetPasswordUseCase _forgetPasswordUseCase;
  final GlobalKey<FormState> emailFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> resetPasswordFormKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController verifyCodeController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  String? userEmail;
  ForgetPasswordViewModel(this._forgetPasswordUseCase)
    : super(ForgetPasswordStates());

  void doIntent(ForgetPasswordEvent event) {
    switch (event) {
      case SubmitEmailEvent():
        _forgetPassword(event);
      case VerifyCodeEvent():
        _verifyResetCode(event);
      case ResetPasswordEvent():
        _resetPassword(event);
      case ToggleNewPasswordVisibilityEvent():
        _toggleNewPasswordVisibility();
      case ToggleConfirmPasswordVisibilityEvent():
        _toggleConfirmPasswordVisibility();
      case UpdateButtonState():
        emit(state.copyWith());
      case ValidateEmailEvent():
        userEmail = emailController.text.trim();
        _validateEmail();
      case ValidateCodeEvent():
        _validateCode();
      case ValidateNewPasswordEvent():
        _validateNewPassword();
      case ResendCodeEvent():
        _resendCode(event);
      case ResetResendCodeState():
        emit(
          state.copyWith(resendCodeState: BaseState<ForgetPasswordEntity>()),
        );
    }
  }

  Future<void> _forgetPassword(SubmitEmailEvent event) async {
    emit(
      state.copyWith(
        forgetPasswordState: BaseState<ForgetPasswordEntity>(isLoading: true),
      ),
    );

    final response = await _forgetPasswordUseCase.callForgetPassword(
      event.email,
    );

    switch (response) {
      case SuccessResponse<ForgetPasswordEntity>():
        emit(
          state.copyWith(
            forgetPasswordState: BaseState<ForgetPasswordEntity>(
              isLoading: false,
              data: response.data,
            ),
            currentEmail: event.email,
          ),
        );
      case ErrorResponse<ForgetPasswordEntity>():
        emit(
          state.copyWith(
            forgetPasswordState: BaseState(
              isLoading: false,
              errorMessage: response.errorMessage,
            ),
          ),
        );
    }
  }

  Future<void> _verifyResetCode(VerifyCodeEvent event) async {
    emit(
      state.copyWith(
        verifyResetCodeState: BaseState<VerifyResetCodeEntity>(isLoading: true),
      ),
    );
    final response = await _forgetPasswordUseCase.callVerifyResetCode(
      event.code,
    );

    switch (response) {
      case SuccessResponse<VerifyResetCodeEntity>():
        emit(
          state.copyWith(
            verifyResetCodeState: BaseState<VerifyResetCodeEntity>(
              isLoading: false,
              data: response.data,
            ),
          ),
        );
      case ErrorResponse<VerifyResetCodeEntity>():
        emit(
          state.copyWith(
            verifyResetCodeState: BaseState<VerifyResetCodeEntity>(
              isLoading: false,
              errorMessage: response.errorMessage,
            ),
          ),
        );
    }
  }

  Future<void> _resetPassword(ResetPasswordEvent event) async {
    emit(
      state.copyWith(
        resetPasswordState: BaseState<ResetPasswordEntity>(isLoading: true),
      ),
    );

    final response = await _forgetPasswordUseCase.callResetPassword(
      event.email,
      event.newPassword,
    );

    switch (response) {
      case SuccessResponse<ResetPasswordEntity>():
        emit(
          state.copyWith(
            resetPasswordState: BaseState<ResetPasswordEntity>(
              isLoading: false,
              data: response.data,
            ),
          ),
        );

      case ErrorResponse<ResetPasswordEntity>():
        emit(
          state.copyWith(
            resetPasswordState: BaseState<ResetPasswordEntity>(
              isLoading: false,
              errorMessage: response.errorMessage,
            ),
          ),
        );
    }
  }

  void _toggleNewPasswordVisibility() {
    emit(state.copyWith(isNewPasswordObscure: !state.isNewPasswordObscure));
  }

  void _toggleConfirmPasswordVisibility() {
    emit(
      state.copyWith(isConfirmPasswordObscure: !state.isConfirmPasswordObscure),
    );
  }

  void _validateEmail() {
    if (emailFormKey.currentState?.validate() ?? false) {
      final event = SubmitEmailEvent(emailController.text.trim());
      _forgetPassword(event);
    }
  }

  void _validateCode() {
    // Code validation is usually done on change or submit, but if we needed a form key:
    // We don't have a specific form key for the code input in this design,
    // usually it's just the pin put field.
    // If we needed one, we'd add verifyCodeFormKey.
    // For now, assuming direct validation or no form key needed for just the pin put.

    final event = VerifyCodeEvent(
      state.currentEmail ?? '',
      verifyCodeController.text.trim(),
    );
    _verifyResetCode(event);
  }

  void _validateNewPassword() {
    if (resetPasswordFormKey.currentState?.validate() ?? false) {
      final event = ResetPasswordEvent(
        state.currentEmail ?? '',
        passwordController.text,
        confirmPasswordController.text,
      );
      _resetPassword(event);
    }
  }

  Future<void> _resendCode(ResendCodeEvent event) async {
    emit(
      state.copyWith(
        resendCodeState: BaseState<ForgetPasswordEntity>(isLoading: true),
      ),
    );

    final response = await _forgetPasswordUseCase.callForgetPassword(
      event.email,
    );

    switch (response) {
      case SuccessResponse<ForgetPasswordEntity>():
        emit(
          state.copyWith(
            resendCodeState: BaseState<ForgetPasswordEntity>(
              isLoading: false,
              data: response.data,
            ),
          ),
        );
      case ErrorResponse<ForgetPasswordEntity>():
        emit(
          state.copyWith(
            resendCodeState: BaseState(
              isLoading: false,
              errorMessage: response.errorMessage,
            ),
          ),
        );
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    verifyCodeController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
