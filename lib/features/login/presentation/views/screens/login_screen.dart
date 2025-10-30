import 'package:exams_app/features/login/data/repo/login_repository_impl.dart';
import 'package:exams_app/features/login/domain/models/user_model.dart';
import 'package:exams_app/features/login/domain/usecases/login_usecase.dart';
import 'package:exams_app/features/login/presentation/view_model/login_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginViewModel _viewModel = LoginViewModel(
    LoginUseCase(
      repository: LoginRepositoryImpl(), 
    ),
  );
  
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _rememberMe = false;
  String? _emailError;

  void _validateEmail(String value) {
    setState(() {
      if (value.isEmpty || !value.contains('@')) {
        _emailError = AppStrings.emailInvalid;
      } else {
        _emailError = null;
      }
    });
  }

  void _login() async {
    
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

    try {
      UserModel user = await _viewModel.login(_emailController.text, _passwordController.text);
      print('Login successful: ${user.name}');
      
      GoRouter.of(context).go('/home');
      
    } catch (e) {
      print('Login failed: $e');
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // كلمة Login في الأعلى
              SizedBox(height: 40),
              Text(
                AppStrings.login,
                style: TextStyles.font14GrayLight.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30),
              
              // Email Field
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
                  onChanged: _validateEmail,
                ),
              ),
              SizedBox(height: 20),
              
              // Password Field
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
              
              // Remember me & Forget password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: _rememberMe,
                        onChanged: (value) {
                          setState(() {
                            _rememberMe = value!;
                          });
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
              
              // Login Button
              ElevatedButton(
                onPressed: _login,
                child: Text(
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
              ),
              SizedBox(height: 20),
              
              // Sign up link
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
    );
  }
}