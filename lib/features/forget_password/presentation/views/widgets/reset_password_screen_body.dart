import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/core/widgets/app_text_button.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/app_router/app_router.dart';
import '../../../../../core/widgets/app_text_form.dart';

class ResetPasswordScreenBody extends StatelessWidget {
  const ResetPasswordScreenBody({super.key});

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
              Text(AppStrings.resetPasswordTitle,style: TextStyles.font18Black),
              verticalSpace(16),
              Text(AppStrings.resetPasswordSubTitle,style: TextStyles.font14GrayLight.copyWith(color: ColorsManager.textGrayDark,),textAlign: TextAlign.center,),
              verticalSpace(32),
              AppTextFormField(hintText: AppStrings.passwordHint, validator: (data){},labelText: AppStrings.newPasswordHint ,contentPadding: EdgeInsets.symmetric(horizontal: 18.w,vertical: 18.h),),
              verticalSpace(20),
              AppTextFormField(hintText: AppStrings.confirmPasswordHint, validator: (data){},labelText: AppStrings.confirmPasswordHint ,contentPadding: EdgeInsets.symmetric(horizontal: 18.w,vertical: 18.h),),

              verticalSpace(48),
              AppTextButton(buttonText: AppStrings.continueButton, textStyle: TextStyles.font16White, onPressed: (){},borderRadius:32 ,)

            ],
          ),
        ),
      ),
    );
  }
}