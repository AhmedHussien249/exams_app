import 'dart:developer';

import 'package:exams_app/core/helpers/app_regex.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/already_have_account_text.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/custom_app_bar.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/signup_button.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/signup_form_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userNameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _isPasswordObscure = true;
  bool _isConfirmPasswordObscure = true;
  bool _isFormValid = false;

  @override
  void dispose() {
    _userNameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  bool _isDataValid() {
   
    
    final isUsernameValid = SignupValidators.validateRequired(
            _userNameController.text, 'error') ==
        null;
    final isFirstNameValid = SignupValidators.validateRequired(
            _firstNameController.text, 'error') ==
        null;
    final isLastNameValid = SignupValidators.validateRequired(
            _lastNameController.text, 'error') ==
        null;
    final isEmailValid =
        SignupValidators.validateEmail(_emailController.text) == null;
    final isPhoneValid =
        SignupValidators.validatePhone(_phoneController.text) == null;
    final isPasswordValid =
        SignupValidators.validatePassword(_passwordController.text) == null;
    final isConfirmPasswordValid =
        SignupValidators.validateConfirmPassword(
                _confirmPasswordController.text, _passwordController.text) ==
            null;

   
    return isUsernameValid &&
        isFirstNameValid &&
        isLastNameValid &&
        isEmailValid &&
        isPhoneValid &&
        isPasswordValid &&
        isConfirmPasswordValid;
  }

   
  void _handleSignUp() {
    
    if (_formKey.currentState!.validate()) {
    
      log('Sign up successful');
    } else {
      
      log('Sign up failed, errors displayed.');
     
      setState(() {
        _isFormValid = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            
           onChanged: () {
              setState(() {
                
                _isFormValid = _isDataValid();
              });
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                CustomAppBar(),
                verticalSpace(24),
                SignupFormFields(
                  userNameController: _userNameController,
                  firstNameController: _firstNameController,
                  lastNameController: _lastNameController,
                  emailController: _emailController,
                  passwordController: _passwordController,
                  confirmPasswordController: _confirmPasswordController,
                  phoneController: _phoneController,
                  isPasswordObscure: _isPasswordObscure,
                  isConfirmPasswordObscure: _isConfirmPasswordObscure,
                  onPasswordVisibilityToggle: () {
                    setState(() => _isPasswordObscure = !_isPasswordObscure);
                  },
                  onConfirmPasswordVisibilityToggle: () {
                    setState(
                      () => _isConfirmPasswordObscure =
                          !_isConfirmPasswordObscure,
                    );
                  },
                ),
                verticalSpace(48),
                SignupButton(onPressed: _handleSignUp, isValid: _isFormValid),
                verticalSpace(16),
                const AlreadyHaveAccountText(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============= Validators Class =============
class SignupValidators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.emailRequired;
    }
    if (!AppRegex.isEmailValid(value)) {
      return AppStrings.emailInvalid;
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordRequired;
    }
    if (!AppRegex.hasMinLength(value)) {
      return AppStrings.passwordTooShort;
    }
    if (!AppRegex.isPasswordValid(value)) {
      return AppStrings.passwordWeak;
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordRequired;
    }
    if (value != password) {
      return AppStrings.passwordMismatch;
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.phoneRequired;
    }
    if (!AppRegex.isPhoneNumberValid(value)) {
      return AppStrings.phoneInvalid;
    }
    return null;
  }

  static String? validateRequired(String? value, String errorMessage) {
    if (value == null || value.isEmpty) {
      return errorMessage;
    }
    return null;
  }
}