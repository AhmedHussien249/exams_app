import 'package:exams_app/features/login/data/repo/login_repository_impl.dart';
import 'package:exams_app/features/login/domain/usecases/login_usecase.dart';
import 'package:exams_app/features/login/presentation/view_model/login_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _rememberMe = false;
  String? _emailError;

  void _validateEmail(String value) {
    if (value.isEmpty || !value.contains('@')) {
      _emailError = AppStrings.emailInvalid;
    } else {
      _emailError = null;
    }
  }

  void _login(BuildContext context) {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please fill all fields',
            style: TextStyles.font16White,
          ),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }

    if (_emailError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppStrings.emailInvalid,
            style: TextStyles.font16White,
          ),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }

    context.read<LoginViewModel>().login(_emailController.text, _passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginViewModel(
        loginUseCase: LoginUseCase(
          repository: LoginRepositoryImpl(),
        ),
      ),
      child: BlocListener<LoginViewModel, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            print('Login successful: ${state.message}');
            GoRouter.of(context).go('/home');
          }
          if (state is LoginError) {
            print('Login failed: ${state.error}');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  AppStrings.errorInvalidCredentials,
                  style: TextStyles.font16White,
                ),
                backgroundColor: Colors.red,
                duration: Duration(seconds: 3),
                behavior: SnackBarBehavior.floating,
                margin: EdgeInsets.all(20),
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: ColorsManager.textWhite,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40),
                  Text(
                    AppStrings.login,
                    style: TextStyles.font14GrayLight.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30),
                  
                  Text(
                    AppStrings.emailLabel,
                    style: TextStyles.font14GrayLight,
                  ),
                  SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    height: 56,
                    child: TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        hintText: AppStrings.emailHint,
                        hintStyle: TextStyles.font14GrayLight,
                        errorText: _emailError,
                        errorStyle: TextStyles.font12GrayDark,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: BorderSide(
                            color: ColorsManager.textGrayLight,
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: BorderSide(
                            color: ColorsManager.mainBlue,
                            width: 1,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: BorderSide(
                            color: ColorsManager.textGrayLight,
                            width: 1,
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      ),
                      onChanged: (value) => _validateEmail(value),
                    ),
                  ),
                  SizedBox(height: 20),
                  
                  Text(
                    AppStrings.passwordLabel,
                    style: TextStyles.font12GrayDark,
                  ),
                  SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    height: 56,
                    child: TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: AppStrings.passwordHint,
                        hintStyle: TextStyles.font14GrayLight,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: BorderSide(
                            color: ColorsManager.textGrayLight,
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: BorderSide(
                            color: ColorsManager.mainBlue,
                            width: 1,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: BorderSide(
                            color: ColorsManager.textGrayLight,
                            width: 1,
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: _rememberMe,
                            onChanged: (value) {
                              _rememberMe = value!;
                            },
                            activeColor: ColorsManager.mainBlue,
                          ),
                          Text(
                            AppStrings.rememberMe,
                            style: TextStyles.font14GrayLight,
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () {
                          GoRouter.of(context).go('/forget-password');
                        },
                        child: Text(
                          AppStrings.forgetPassword,
                          style: TextStyles.font14GrayLight.copyWith(
                            color: ColorsManager.mainBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  
                  BlocBuilder<LoginViewModel, LoginState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        onPressed: state is LoginLoading ? null : () => _login(context),
                        child: state is LoginLoading 
                            ? CircularProgressIndicator(color: Colors.white)
                            : Text(
                                AppStrings.login,
                                style: TextStyles.font16White,
                              ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorsManager.mainBlue,
                          foregroundColor: ColorsManager.textWhite,
                          minimumSize: Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.dontHaveAccount,
                        style: TextStyles.font14GrayLight,
                      ),
                      TextButton(
                        onPressed: () {
                          GoRouter.of(context).go('/signup');
                        },
                        child: Text(
                          AppStrings.signUp,
                          style: TextStyles.font14GrayLight.copyWith(
                            color: ColorsManager.mainBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}