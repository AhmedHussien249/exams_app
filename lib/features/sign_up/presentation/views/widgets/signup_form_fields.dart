// ============= Form Fields Widget =============
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/email_field.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/name_fields_row.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/password_field_row.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/phone_field.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/user_name_field.dart';
import 'package:flutter/material.dart';

class SignupFormFields extends StatelessWidget {
  final TextEditingController userNameController;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final TextEditingController phoneController;
  final bool isPasswordObscure;
  final bool isConfirmPasswordObscure;
  final VoidCallback onPasswordVisibilityToggle;
  final VoidCallback onConfirmPasswordVisibilityToggle;

  const SignupFormFields({
    super.key,
    required this.userNameController,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.phoneController,
    required this.isPasswordObscure,
    required this.isConfirmPasswordObscure,
    required this.onPasswordVisibilityToggle,
    required this.onConfirmPasswordVisibilityToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        UserNameField(controller: userNameController),
        verticalSpace(24),
        NameFieldsRow(
          firstNameController: firstNameController,
          lastNameController: lastNameController,
        ),
        verticalSpace(24),
        EmailField(controller: emailController),
        verticalSpace(24),
        PasswordFieldsRow(
          passwordController: passwordController,
          confirmPasswordController: confirmPasswordController,
          isPasswordObscure: isPasswordObscure,
          isConfirmPasswordObscure: isConfirmPasswordObscure,
          onPasswordVisibilityToggle: onPasswordVisibilityToggle,
          onConfirmPasswordVisibilityToggle: onConfirmPasswordVisibilityToggle,
        ),
        verticalSpace(24),
        PhoneField(controller: phoneController),
      ],
    );
  }
}
