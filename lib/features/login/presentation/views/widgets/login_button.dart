import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isEnabled;

  const LoginButton({
    super.key,
    required this.onPressed,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextButton(
      buttonText: AppStrings.login,
      textStyle: TextStyles.font16White,
      onPressed: isEnabled ? onPressed : () {},
      borderRadius: 24.r,
      buttonHeight: 48.h,
      backgroundColor: isEnabled ? ColorsManager.mainBlue : Colors.grey[400],
    );
  }
}
