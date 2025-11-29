// lib/features/sign_up/presentation/views/widgets/phone_field.dart

import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/form_validator/form_validators.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PhoneField extends StatelessWidget {
  final TextEditingController? controller;

  const PhoneField({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      controller: controller,
      labelText: AppStrings.phoneLabel, hintText: '', validator: (String? p1) {  },
    );
  }
}

class PasswordField extends StatelessWidget {
  const PasswordField({super.key, this.controller});
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      hintText: AppStrings.phoneHint,
      validator: (value) =>
          FormValidators.validateRequired(value, AppStrings.phoneRequired),
      controller: controller,
      labelText: AppStrings.passwordLabel,
      isObscureText: true,
      suffixIcon: Padding(
        padding: const EdgeInsets.only(right: 12.0),
        child: TextButton(
          onPressed: () {
            context.pushNamed(Routes.resetPasswordName);
          },
          child: Text(
            AppStrings.change,
            style: TextStyles.font14GrayLight(
              context,
            ).copyWith(color: ColorsManager.mainBlue),
          ),
        ),
      ),
    );
  }
}
