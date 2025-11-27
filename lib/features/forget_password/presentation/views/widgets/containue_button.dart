import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';

class ContinueButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isEnabled;

  const ContinueButton({
    super.key,
    required this.onPressed,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextButton(
      buttonText: AppStrings.continueButton,
      textStyle: TextStyles.font16White(context),
      onPressed: isEnabled ? onPressed : () {},
      borderRadius: 24,
      buttonHeight: 48,
      backgroundColor: isEnabled ? ColorsManager.mainBlue : Colors.grey[400],
    );
  }
}
