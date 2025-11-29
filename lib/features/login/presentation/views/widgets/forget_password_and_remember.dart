import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/font_weight_helper.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ForgetPasswordAndRememberRow extends StatelessWidget {
  final bool rememberMe;
  final ValueChanged<bool> onRememberMeChanged;

  const ForgetPasswordAndRememberRow({
    super.key,
    required this.rememberMe,
    required this.onRememberMeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Remember Me
        Flexible(
          child: Row(
            children: [
              SizedBox(
                height: 20,
                width: 20,
                child: Checkbox(
                  value: rememberMe,
                  onChanged: (value) => onRememberMeChanged(value ?? false),
                  activeColor: ColorsManager.mainBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  side: const BorderSide(
                    color: ColorsManager.textGrayDark,
                    width: 1.5,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  AppStrings.rememberMe,
                  style: TextStyles.font14GrayLight(
                    context,
                  ).copyWith(color: ColorsManager.textBlack),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        // Forget Password
        Flexible(
          child: GestureDetector(
            onTap: () {
              context.pushNamed(Routes.forgetPasswordFlowName);
            },
            child: Text(
              AppStrings.forgetPassword,
              style: TextStyles.font14GrayLight(context).copyWith(
                color: ColorsManager.textBlack,
                fontWeight: FontWeightHelper.medium,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
