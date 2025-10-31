// lib/features/sign_up/presentation/views/widgets/email_field.dart

import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:exams_app/features/sign_up/core/form_validators.dart';
import 'package:flutter/material.dart';

class EmailField extends StatelessWidget {
  final TextEditingController controller;

  const EmailField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      controller: controller,
      hintText: AppStrings.emailHint,
      labelText: AppStrings.emailLabel,
      validator: FormValidators.validateEmail,
    );
  }
}
