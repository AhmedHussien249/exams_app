// lib/features/sign_up/presentation/views/widgets/phone_field.dart

import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:flutter/material.dart';

class PhoneField extends StatelessWidget {
  final TextEditingController? controller;

  const PhoneField({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      controller: controller,
      labelText: AppStrings.phoneLabel,
    );
  }
}

class PasswordField extends StatelessWidget {
  const PasswordField({super.key, this.controller});
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      controller: controller,
      labelText: AppStrings.passwordLabel,
      isObscureText: true,
      suffixIcon: Padding(
        padding: const EdgeInsets.only(right: 12.0),
        child: TextButton(
          onPressed: () {
          
          },
          child: const Text(
            AppStrings.change,
            style: TextStyle(
              color: ColorsManager.mainBlue,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
