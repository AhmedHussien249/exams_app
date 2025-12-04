// lib/features/login/presentation/view_model/login_view_model.dart

import 'dart:developer';

import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/login/domain/entity/user_entity.dart';
import 'package:exams_app/features/login/domain/usecases/login_usecase.dart';
import 'package:exams_app/features/login/presentation/view_model/login_event.dart';
import 'package:exams_app/features/login/presentation/view_model/login_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginViewModel extends Cubit<LoginStates> {
  final LoginUseCase _loginUseCase;
  final AppPreferences _appPreferences;

  // --- Controllers and Keys ---
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  LoginViewModel(this._loginUseCase, this._appPreferences)
    : super(LoginStates()) {
    doIntent(InitLogin());
  }

  void doIntent(LoginEvents event) {
    switch (event) {
      case InitLogin():
        _init();
        break;

      case DisposeLogin():
        _removeListenersAndDispose();
        break;

      case UpdateButtonState():
        _updateButtonState();
        break;

      case TogglePasswordVisibility():
        emit(state.copyWith(isPasswordObscure: !state.isPasswordObscure));
        break;

      case SetRememberMe(value: final val):
        emit(state.copyWith(isRememberMe: val));
        break;

      case ValidateAndSubmit():
        _validateAndLogin();
        break;

      case DoLoginEvent():
        _doLogin(event);
        break;
    }
  }

  void _init() {
    _addListeners();
    _loadRememberMe();
  }

  void _addListeners() {
    emailController.addListener(_onTextChanged);
    passwordController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    doIntent(UpdateButtonState());
  }

  void _loadRememberMe() {
    final bool isRemembered = _appPreferences.isRemembered();
    emit(state.copyWith(isRememberMe: isRemembered));
  }

  void _removeListenersAndDispose() {
    emailController.removeListener(_onTextChanged);
    passwordController.removeListener(_onTextChanged);
    emailController.dispose();
    passwordController.dispose();
  }

  void _updateButtonState() {
    final bool allFieldsFilled =
        emailController.text.isNotEmpty && passwordController.text.isNotEmpty;

    if (allFieldsFilled != state.isButtonEnabled) {
      emit(state.copyWith(isButtonEnabled: allFieldsFilled));
    }
  }

  Future<void> _validateAndLogin() async {
    if (formKey.currentState?.validate() ?? false) {
      await _appPreferences.setRememberMe(state.isRememberMe);

      final event = DoLoginEvent(
        email: emailController.text,
        password: passwordController.text,
      );

      _doLogin(event);
    } else {
      emit(
        state.copyWith(autovalidateMode: AutovalidateMode.onUserInteraction),
      );
    }
  }

  Future<void> _doLogin(DoLoginEvent event) async {
    emit(
      state.copyWith(
        loginState: BaseState<UserEntity>(isLoading: true, errorMessage: null),
      ),
    );

    final response = await _loginUseCase.call(
      email: event.email,
      password: event.password,
    );

    switch (response) {
      case SuccessResponse<UserEntity>():
        log(
          ' LOGIN SUCCESS: User: ${response.data.username}',
          name: 'LoginResponse',
        );
        emit(
          state.copyWith(
            loginState: BaseState<UserEntity>(
              isLoading: false,
              data: response.data,
            ),
          ),
        );
      case ErrorResponse<UserEntity>():
        log(' LOGIN ERROR: ${response.errorMessage}', name: 'LoginResponse');
        emit(
          state.copyWith(
            loginState: BaseState<UserEntity>(
              isLoading: false,
              errorMessage: response.errorMessage,
            ),
          ),
        );
    }
  }

  @override
  Future<void> close() {
    doIntent(DisposeLogin());
    return super.close();
  }
  void clearLoginError() {
  emit(
    state.copyWith(
      loginState: BaseState<UserEntity>(
        errorMessage: null,
        data: state.loginState?.data,
        isLoading: false,
      ),
    ),
  );
  }
}