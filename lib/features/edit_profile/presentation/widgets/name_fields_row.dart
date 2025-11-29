// ============= Name Fields Row =============
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:exams_app/core/form_validator/form_validators.dart';
import 'package:flutter/material.dart';

class NameFieldsRow extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;

  const NameFieldsRow({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppTextFormField(
            controller: firstNameController,
            hintText: AppStrings.firstNameHint,
            labelText: AppStrings.firstNameLabel,
            validator: (value) => FormValidators.validateRequired(
              value,
              AppStrings.firstNameRequired,
            ),
          ),
        ),
        horizontalSpace(context, 12),
        Expanded(
          child: AppTextFormField(
            controller: lastNameController,
            hintText: AppStrings.lastNameHint,
            labelText: AppStrings.lastNameLabel,
            validator: (value) => FormValidators.validateRequired(
              value,
              AppStrings.lastNameRequired,
            ),
          ),
        ),
      ],
    );
  }
}
