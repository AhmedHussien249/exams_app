import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/widgets.dart';

class PasswordSubTittleText extends StatelessWidget {
  const PasswordSubTittleText({super.key});

  @override
  Widget build(BuildContext context) {
    return  Text(
                  AppStrings.forgetPasswordInstruction,
                  style: TextStyles.font14GrayLight.copyWith(
                    color: ColorsManager.textGrayDark,
                  ),
                  textAlign: TextAlign.center,
                );
  }
}