import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/edit_profile_screen_body.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      body: EditProfileScreenBody(),
    );
  }
}
