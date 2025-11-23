import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:exams_app/core/theming/app_strings.dart';

class ContinueButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ContinueButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextButton(
      buttonText: AppStrings.continueButton,
      textStyle: TextStyles.font16White,
      onPressed: onPressed,
      borderRadius: 32,
    );
  }
}
