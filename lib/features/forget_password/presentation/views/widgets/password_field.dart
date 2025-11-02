
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PasswordField extends StatelessWidget {
  const PasswordField({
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
      suffixIcon: Icon(Icons.visibility_off_outlined),
      isObscureText: true,
      controller: controller,
      hintText: textHint,
      validator: validator,
      labelText: textLabel, 
      contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
    );
  }
}
