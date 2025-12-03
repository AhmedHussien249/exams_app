import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class LogoText extends StatelessWidget {
  const LogoText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      HomeStrings.logo,
      style: TextStyles.font20Black(
        context,
      ).copyWith(color: ColorsManager.mainBlue),
    );
  }
}
