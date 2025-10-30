// ============= Signup Button =============
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupButton extends StatelessWidget {
  final VoidCallback onPressed;
final bool isValid;
  const SignupButton({super.key, required this.onPressed, required this.isValid, });

  @override
  Widget build(BuildContext context) {
    return AppTextButton(
      buttonText: AppStrings.signUp,
      textStyle: TextStyles.font16White,
      onPressed: onPressed,
      borderRadius: 24.r,
      buttonHeight: 48.h,
      backgroundColor: isValid ? ColorsManager.mainBlue : ColorsManager.textGrayLight,
    );
  }
}