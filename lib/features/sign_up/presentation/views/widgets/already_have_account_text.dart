import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/font_weight_helper.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AlreadyHaveAccountText extends StatelessWidget {
  const AlreadyHaveAccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: AppStrings.alreadyHaveAccount,
              style: TextStyles.font14GrayLight(context),
            ),
            TextSpan(
              text: AppStrings.login,
              style: TextStyles.font14GrayLight(context).copyWith(
                color: ColorsManager.mainBlue,
                fontWeight: FontWeightHelper.semiBold,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  context.pop();
                },
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
