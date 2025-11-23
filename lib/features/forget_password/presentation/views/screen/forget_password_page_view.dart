import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/forget_password_page_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgetPasswordPageView extends StatelessWidget {
  const ForgetPasswordPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ForgetPasswordViewModel>(),
      child: Scaffold(
        backgroundColor: ColorsManager.textWhite,
        body: ForgetPasswordPageViewBody(),
      ),
    );
  }
}
