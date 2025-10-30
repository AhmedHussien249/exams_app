import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ForgetPasswordScreenBody extends StatelessWidget {
  const ForgetPasswordScreenBody({super.key});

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
              Text(AppStrings.forgetPasswordTitle,style: TextStyles.font18Black),
              verticalSpace(16),
              Text(AppStrings.forgetPasswordInstruction,style: TextStyles.font14GrayLight.copyWith(color: ColorsManager.textGrayDark,)),
              verticalSpace(32),
              AppTextFormField(hintText: AppStrings.emailHint, validator: (data){},labelText: AppStrings.emailLabel ,contentPadding: EdgeInsets.symmetric(horizontal: 18.w,vertical: 18.h),),
              verticalSpace(48),
              AppTextButton(buttonText: AppStrings.continueButton, textStyle: TextStyles.font16White, onPressed: (){GoRouter.of(context).pushNamed(Routes.verificationEmailName);},borderRadius:32 ,)

            ],
          ),
        ),
      ),
    );
  }
}