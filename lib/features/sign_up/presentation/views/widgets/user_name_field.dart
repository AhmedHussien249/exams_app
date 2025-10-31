// lib/features/sign_up/presentation/views/widgets/user_name_field.dart

import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:exams_app/features/sign_up/core/form_validators.dart';
import 'package:flutter/material.dart';

class UserNameField extends StatelessWidget {
  final TextEditingController controller;

  const UserNameField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      controller: controller,
      hintText: AppStrings.userNameHint,
      labelText: AppStrings.userNameLabel,
      validator: (value) =>
          FormValidators.validateRequired(value, AppStrings.nameRequired),
    );
  }
}