import 'package:exams_app/core/form_validator/form_validators.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:flutter/material.dart';

class EmailAndPasswordFields extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isPasswordObscure;
  final VoidCallback onPasswordVisibilityToggle;

  const EmailAndPasswordFields({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.isPasswordObscure,
    required this.onPasswordVisibilityToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Email Field
        AppTextFormField(
          controller: emailController,
          hintText: AppStrings.emailHint,
          labelText: AppStrings.emailLabel,
          validator: FormValidators.validateEmail,
        ),
        verticalSpace(context, 24),
        // Password Field
        AppTextFormField(
          controller: passwordController,
          hintText: AppStrings.passwordHint,
          labelText: AppStrings.passwordLabel,
          isObscureText: isPasswordObscure,
          suffixIcon: IconButton(
            icon: Icon(
              isPasswordObscure
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: ColorsManager.textGrayDark,
            ),
            onPressed: onPasswordVisibilityToggle,
          ),
          validator: FormValidators.validatePassword,
        ),
      ],
    );
  }
}
