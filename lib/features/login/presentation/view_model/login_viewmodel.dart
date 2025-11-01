// lib/features/login/presentation/view_model/login_viewmodel.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/login_usecase.dart';

@immutable
abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String message;
  LoginSuccess(this.message);
}

class LoginError extends LoginState {
  final String error;
  LoginError(this.error);
}

class LoginViewModel extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;

  LoginViewModel({required this.loginUseCase}) : super(LoginInitial());

  Future<void> login(String email, String password) async {
    emit(LoginLoading());
    try {
      final user = await loginUseCase.call(email, password);
      emit(LoginSuccess('مرحباً ${user.name}!'));
    } catch (e) {
      emit(LoginError(e.toString()));
    }
  }
}