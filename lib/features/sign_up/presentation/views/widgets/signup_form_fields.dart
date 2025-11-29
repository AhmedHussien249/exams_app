import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/features/sign_up/presentation/models/password_field_model.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/email_field.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/name_fields_row.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/password_field_row.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/phone_field.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/user_name_field.dart';
import 'package:flutter/material.dart';

class SignupFormFields extends StatelessWidget {
  final TextEditingController userNameController;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final PasswordFieldData passwordData;

  const SignupFormFields({
    super.key,
    required this.userNameController,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.phoneController,
    required this.passwordData,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        UserNameField(controller: userNameController),
        verticalSpace(context, 24),
        NameFieldsRow(
          firstNameController: firstNameController,
          lastNameController: lastNameController,
        ),
        verticalSpace(context, 24),
        EmailField(controller: emailController),
        verticalSpace(context, 24),
        PasswordFieldsRow(data: passwordData),
        verticalSpace(context, 24),
        PhoneField(controller: phoneController),
      ],
    );
  }
}
