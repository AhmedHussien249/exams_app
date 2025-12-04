// lib/features/sign_up/presentation/view_model/sign_up_view_model.dart

import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/sign_up/domain/entity/user_entity.dart';
import 'package:exams_app/features/sign_up/domain/use_cases/sign_up_use_case.dart';
import 'package:exams_app/features/sign_up/presentation/view_model/sign_up_events.dart';
import 'package:exams_app/features/sign_up/presentation/view_model/sign_up_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignUpViewModel extends Cubit<SignUpStates> {
  final SignUpUseCase _signUpUseCase;

  // --- Controllers and Keys ---
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  SignUpViewModel(this._signUpUseCase) : super(SignUpStates()) {
    doIntent(InitSignUp());
  }

  void doIntent(SignUpEvents event) {
    switch (event) {
      case InitSignUp():
        _addListeners();
        break;

      case DisposeSignUp():
        _removeListenersAndDispose();
        break;

      case UpdateButtonState():
        _updateButtonState();
        break;

      case TogglePasswordVisibility():
        emit(state.copyWith(isPasswordObscure: !state.isPasswordObscure));
        break;

      case ToggleConfirmPasswordVisibility():
        emit(
          state.copyWith(
            isConfirmPasswordObscure: !state.isConfirmPasswordObscure,
          ),
        );
        break;

      case ValidateAndSubmit():
        _validateAndSignUp();
        break;

      case DoSignUpEvent():
        _doSignUp(event);
        break;
    }
  }

  void _addListeners() {
    userNameController.addListener(() => doIntent(UpdateButtonState()));
    firstNameController.addListener(() => doIntent(UpdateButtonState()));
    lastNameController.addListener(() => doIntent(UpdateButtonState()));
    emailController.addListener(() => doIntent(UpdateButtonState()));
    passwordController.addListener(() => doIntent(UpdateButtonState()));
    confirmPasswordController.addListener(() => doIntent(UpdateButtonState()));
    phoneController.addListener(() => doIntent(UpdateButtonState()));
  }

  void _removeListenersAndDispose() {
    userNameController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
  }

  void _updateButtonState() {
    final bool allFieldsFilled =
        userNameController.text.isNotEmpty &&
        firstNameController.text.isNotEmpty &&
        lastNameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty &&
        confirmPasswordController.text.isNotEmpty &&
        phoneController.text.isNotEmpty;

    if (allFieldsFilled != state.isButtonEnabled) {
      emit(state.copyWith(isButtonEnabled: allFieldsFilled));
    }
  }

  void _validateAndSignUp() {
    if (formKey.currentState?.validate() ?? false) {
      final event = DoSignUpEvent(
        username: userNameController.text.trim(),
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        password: passwordController.text.trim(),
      );

      _doSignUp(event);
    } else {
      emit(
        state.copyWith(autovalidateMode: AutovalidateMode.onUserInteraction),
      );
    }
  }

  Future<void> _doSignUp(DoSignUpEvent event) async {
    emit(state.copyWith(signUpState: BaseState<UserEntity>(isLoading: true)));

    final response = await _signUpUseCase.call(
      username: event.username,
      firstName: event.firstName,
      lastName: event.lastName,
      email: event.email,
      phone: event.phone,
      password: event.password,
    );

    switch (response) {
      case SuccessResponse<UserEntity>():
        emit(
          state.copyWith(
            signUpState: BaseState<UserEntity>(
              isLoading: false,
              data: response.data,
            ),
          ),
        );
      case ErrorResponse<UserEntity>():
        emit(
          state.copyWith(
            signUpState: BaseState<UserEntity>(
              isLoading: false,
              errorMessage: response.errorMessage,
            ),
          ),
        );
    }
  }

  @override
  Future<void> close() {
    doIntent(DisposeSignUp());
    return super.close();
  }
}
