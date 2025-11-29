import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/change_password/change_password_view_model.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/reset_password_body_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChangePasswordViewModel>(),
      child: const Scaffold(
        backgroundColor: ColorsManager.textWhite,
        body: ResetPasswordScreenBody()),
    );
  }
}
