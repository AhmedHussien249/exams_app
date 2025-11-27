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
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController verifyCodeController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  String? userEmail;
  ForgetPasswordViewModel(this._forgetPasswordUseCase)
    : super(ForgetPasswordStates()) {
    emailController.addListener(_validateEmailInput);
    verifyCodeController.addListener(_validateCodeInput);
    passwordController.addListener(_validatePasswordInput);
    confirmPasswordController.addListener(_validatePasswordInput);
  }

  void _validateEmailInput() {
    final email = emailController.text.trim();
    final isValid =
        email.isNotEmpty &&
        RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
    emit(state.copyWith(isEmailValid: isValid));
  }

  void _validateCodeInput() {
    final code = verifyCodeController.text.trim();
    final isValid = code.length == 6;
    emit(state.copyWith(isCodeValid: isValid));
  }

  void _validatePasswordInput() {
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;
    final isValid =
        password.isNotEmpty &&
        confirmPassword.isNotEmpty &&
        password == confirmPassword &&
        password.length >= 8; // Assuming min length 8
    emit(state.copyWith(isPasswordValid: isValid));
  }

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
      event.email,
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
    if (formKey.currentState?.validate() ?? false) {
      final event = SubmitEmailEvent(emailController.text.trim());
      _forgetPassword(event);
    }
  }

  void _validateCode() {
    if (formKey.currentState?.validate() ?? false) {
      final event = VerifyCodeEvent(
        state.currentEmail ?? '',
        verifyCodeController.text.trim(),
      );
      _verifyResetCode(event);
    }
  }

  void _validateNewPassword() {
    if (formKey.currentState?.validate() ?? false) {
      final event = ResetPasswordEvent(
        state.currentEmail ?? '',
        passwordController.text,
        confirmPasswordController.text,
      );
      _resetPassword(event);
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
