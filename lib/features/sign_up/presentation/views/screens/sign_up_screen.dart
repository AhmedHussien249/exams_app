import 'dart:developer';

import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/sign_up/presentation/data/password_field_model.dart';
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
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();

    _userNameController.addListener(_updateButtonState);
    _firstNameController.addListener(_updateButtonState);
    _lastNameController.addListener(_updateButtonState);
    _emailController.addListener(_updateButtonState);
    _passwordController.addListener(_updateButtonState);
    _confirmPasswordController.addListener(_updateButtonState);
    _phoneController.addListener(_updateButtonState);
  }

  void _updateButtonState() {
    final bool allFieldsFilled =
        _userNameController.text.isNotEmpty &&
        _firstNameController.text.isNotEmpty &&
        _lastNameController.text.isNotEmpty &&
        _emailController.text.isNotEmpty &&
        _passwordController.text.isNotEmpty &&
        _confirmPasswordController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty;

    if (allFieldsFilled != _isButtonEnabled) {
      setState(() {
        _isButtonEnabled = allFieldsFilled;
      });
    }
  }

  @override
  void dispose() {
    _userNameController.removeListener(_updateButtonState);
    _firstNameController.removeListener(_updateButtonState);
    _lastNameController.removeListener(_updateButtonState);
    _emailController.removeListener(_updateButtonState);
    _passwordController.removeListener(_updateButtonState);
    _confirmPasswordController.removeListener(_updateButtonState);
    _phoneController.removeListener(_updateButtonState);
    _userNameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _handleSignUp() {
    if (!_isButtonEnabled) return;

    if (_formKey.currentState!.validate()) {
      log('Sign up successful');
      // TODO: Navigate or call your signup logic
    } else {
      log('Sign up failed, errors displayed.');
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

            autovalidateMode: AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomAppBar(title: AppStrings.signUp),
                verticalSpace(24),
                SignupFormFields(
                  userNameController: _userNameController,
                  firstNameController: _firstNameController,
                  lastNameController: _lastNameController,
                  emailController: _emailController,
                  phoneController: _phoneController,
                  passwordData: PasswordFieldData(
                    passwordController: _passwordController,
                    confirmPasswordController: _confirmPasswordController,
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
                ),
                verticalSpace(48),
                SignupButton(
                  onPressed: _handleSignUp,

                  isEnabled: _isButtonEnabled,
                ),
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
