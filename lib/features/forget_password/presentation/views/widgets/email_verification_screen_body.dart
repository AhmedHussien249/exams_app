import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/custom_app_bar.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/pin_put.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EmailVerificationScreenBody extends StatelessWidget {
  const EmailVerificationScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8,top: 16),
                child: CustomAppBar(),
              ),
              verticalSpace(40),
              Text(AppStrings.emailVerification,style: TextStyles.font18Black),
              verticalSpace(16),
              Text(AppStrings.verificationInstruction,style: TextStyles.font14GrayLight.copyWith(color: ColorsManager.textGrayDark,),textAlign: TextAlign.center,),
              verticalSpace(32),
              BuildPinPut(),
              verticalSpace(24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(AppStrings.didntReceiveCode,style: TextStyles.font16Black,),
                  Text(AppStrings.resend,style: TextStyles.font16Black.copyWith(color: ColorsManager.mainBlue, decoration: TextDecoration.underline,decorationColor: ColorsManager.mainBlue,decorationThickness: 1.3),),

                ],
              ),
              verticalSpace(48),
              AppTextButton(buttonText: AppStrings.continueButton, textStyle: TextStyles.font16White, onPressed: (){GoRouter.of(context).pushNamed(Routes.resetPasswordName);},borderRadius:32 ,)
              

            ],
          ),
        ),
      ),
    );
  }
}