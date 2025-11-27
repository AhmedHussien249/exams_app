import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/custom_app_bar.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/email_field.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/phone_field.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/profile_logo.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/user_name_field.dart';
import 'package:exams_app/features/sign_up/presentation/views/widgets/name_fields_row.dart';
import 'package:flutter/material.dart';

class EditProfileScreenBody extends StatelessWidget {
  const EditProfileScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              verticalSpace(16),
              CustomAppBar(name: AppStrings.profile),
              verticalSpace(35),
              ProfileLogo(),
              verticalSpace(24),
              UserNameField(),
              verticalSpace(16),
              NameFieldsRow(),
              verticalSpace(16),
              EmailField(),
              verticalSpace(16),
              PhoneField(),
              verticalSpace(16),
              PhoneField(),
            ],
          ),
        ),
      ),
    );
  }
}
