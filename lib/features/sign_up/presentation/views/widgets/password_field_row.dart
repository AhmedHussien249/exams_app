// lib/features/sign_up/presentation/views/widgets/password_field_row.dart

import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:exams_app/core/form_validator/form_validators.dart';
import 'package:exams_app/features/sign_up/presentation/models/password_field_model.dart';
import 'package:flutter/material.dart';

class PasswordFieldsRow extends StatelessWidget {
  final PasswordFieldData data;

  const PasswordFieldsRow({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppTextFormField(
            controller: data.passwordController,
            hintText: AppStrings.passwordHint,
            labelText: AppStrings.passwordLabel,
            isObscureText: data.isPasswordObscure,
            suffixIcon: IconButton(
              icon: Icon(
                data.isPasswordObscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: ColorsManager.textGrayDark,
              ),
              onPressed: data.onPasswordVisibilityToggle,
            ),
            validator: FormValidators.validatePassword,
          ),
        ),
        horizontalSpace(12),
        Expanded(
          child: AppTextFormField(
            controller: data.confirmPasswordController,
            hintText: AppStrings.confirmPasswordHint,
            labelText: AppStrings.confirmPasswordHint,
            isObscureText: data.isConfirmPasswordObscure,
            suffixIcon: IconButton(
              icon: Icon(
                data.isConfirmPasswordObscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: ColorsManager.textGrayDark,
              ),
              onPressed: data.onConfirmPasswordVisibilityToggle,
            ),
            validator: (value) => FormValidators.validateConfirmPassword(
              value,
              data.passwordController.text,
            ),
          ),
        ),
      ],
    );
  }
}
