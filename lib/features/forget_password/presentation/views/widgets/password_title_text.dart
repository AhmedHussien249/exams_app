import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/widgets.dart';

class PasswordTitleText extends StatelessWidget {
  const PasswordTitleText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
                  AppStrings.forgetPasswordTitle,
                  style: TextStyles.font18Black,
                );
  }
}