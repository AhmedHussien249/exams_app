import 'package:exams_app/core/form_validator/form_validators.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:flutter/widgets.dart';

class EmailField extends StatelessWidget {
  const EmailField({
    super.key,
    required this.controller,
    required this.textHint,
    required this.textLabel,
    required this.validator,
  });
  final TextEditingController controller;
  final String textHint;
  final String textLabel;
  final dynamic Function(String?) validator;

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      hintText: textHint,
      labelText: textLabel,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      controller: controller,
      validator: FormValidators.validateEmail,
    );
  }
}
