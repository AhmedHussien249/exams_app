import 'package:exams_app/features/edit_profile/presentation/widgets/reset_password_body_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResetPasswordScreenBody(),
    );
  }
}