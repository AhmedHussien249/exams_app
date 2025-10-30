// ============= Password Fields Row =============
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:exams_app/features/sign_up/presentation/views/screens/sign_up_screen.dart';
import 'package:flutter/material.dart';

class PasswordFieldsRow extends StatelessWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool isPasswordObscure;
  final bool isConfirmPasswordObscure;
  final VoidCallback onPasswordVisibilityToggle;
  final VoidCallback onConfirmPasswordVisibilityToggle;

  const PasswordFieldsRow({
    super.key,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.isPasswordObscure,
    required this.isConfirmPasswordObscure,
    required this.onPasswordVisibilityToggle,
    required this.onConfirmPasswordVisibilityToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppTextFormField(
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
            validator: SignupValidators.validatePassword,
          ),
        ),
        horizontalSpace(12),
        Expanded(
          child: AppTextFormField(
            controller: confirmPasswordController,
            hintText: AppStrings.confirmPasswordHint,
            labelText: AppStrings.confirmPasswordHint,
            isObscureText: isConfirmPasswordObscure,
            suffixIcon: IconButton(
              icon: Icon(
                isConfirmPasswordObscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: ColorsManager.textGrayDark,
              ),
              onPressed: onConfirmPasswordVisibilityToggle,
            ),
            validator: (value) => SignupValidators.validateConfirmPassword(
              value,
              passwordController.text,
            ),
          ),
        ),
      ],
    );
  }
}
