import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/font_weight_helper.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DontHaveAccountText extends StatelessWidget {
  const DontHaveAccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: AppStrings.dontHaveAccount,
              style: TextStyles.font14GrayLight(context),
            ),
            TextSpan(
              text: AppStrings.signUp,
              style: TextStyles.font14GrayLight(context).copyWith(
                color: ColorsManager.mainBlue,
                fontWeight: FontWeightHelper.semiBold,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  context.pushNamed(Routes.signupName);
                },
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
