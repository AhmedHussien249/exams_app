import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/login/domain/entity/user_entity.dart';

class LoginStates {
  final BaseState<UserEntity>? loginState;
  final bool isPasswordObscure;
  final bool isRememberMe;
  final bool isButtonEnabled;

  LoginStates({
    this.loginState,
    this.isPasswordObscure = true,
    this.isRememberMe = false,
    this.isButtonEnabled = false,
  });

  LoginStates copyWith({
    BaseState<UserEntity>? loginState,
    bool? isPasswordObscure,
    bool? isRememberMe,
    bool? isButtonEnabled,
  }) {
    return LoginStates(
      loginState: loginState ?? this.loginState,
      isPasswordObscure: isPasswordObscure ?? this.isPasswordObscure,
      isRememberMe: isRememberMe ?? this.isRememberMe,
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
    );
  }
}
