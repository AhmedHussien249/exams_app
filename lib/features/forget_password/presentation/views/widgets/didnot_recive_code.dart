import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/widgets.dart';

class DidnotReciveCode extends StatelessWidget {
  const DidnotReciveCode({super.key, this.onTap});
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(AppStrings.didntReceiveCode, style: TextStyles.font16Black),
        GestureDetector(
          onTap: onTap,
          child: Text(
            AppStrings.resend,
            style: TextStyles.font16Black.copyWith(
              color: ColorsManager.mainBlue,
              decoration: TextDecoration.underline,
              decorationColor: ColorsManager.mainBlue,
              decorationThickness: 1.3,
            ),
          ),
        ),
      ],
    );
  }
}
