import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DidnotReciveCode extends StatelessWidget {
  const DidnotReciveCode({super.key, this.onTap});
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: AppStrings.didntReceiveCode,
            style: TextStyles.font16Black(context),
          ),
          TextSpan(
            text: AppStrings.resend,
            style: TextStyles.font16Black(context).copyWith(
              color: ColorsManager.mainBlue,
              decoration: TextDecoration.underline,
              decorationColor: ColorsManager.mainBlue,
              decorationThickness: 1.3,
            ),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
