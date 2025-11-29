// lib/features/sign_up/presentation/views/widgets/signup_button.dart

import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';

class UpdateButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isEnabled;

  const UpdateButton({
    super.key,
    required this.onPressed,
    required this.isEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextButton(
      buttonText: AppStrings.update,
      textStyle: TextStyles.font16White(context),
      onPressed: isEnabled ? onPressed : () {},
      borderRadius: 24,
      buttonHeight: 48,
      backgroundColor: isEnabled
          ? ColorsManager.mainBlue
          : ColorsManager.textGrayLight,
    );
  }
}
