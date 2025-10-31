import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/app_regex.dart';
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

class ForgetPasswordScreenBody extends StatefulWidget {
  const ForgetPasswordScreenBody({super.key});

  @override
  State<ForgetPasswordScreenBody> createState() =>
      _ForgetPasswordScreenBodyState();
}

class _ForgetPasswordScreenBodyState extends State<ForgetPasswordScreenBody> {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.textWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8, top: 16),
                  child: CustomAppBar(),
                ),
                verticalSpace(40),
                Text(
                  AppStrings.forgetPasswordTitle,
                  style: TextStyles.font18Black,
                ),
                verticalSpace(16),
                Text(
                  AppStrings.forgetPasswordInstruction,
                  style: TextStyles.font14GrayLight.copyWith(
                    color: ColorsManager.textGrayDark,
                  ),
                  textAlign: TextAlign.center,
                ),
                verticalSpace(32),
                AppTextFormField(
                  hintText: AppStrings.emailHint,
                  labelText: AppStrings.emailLabel,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 18.h,
                  ),
                  controller: _emailController,
                  validator: (data) {
                    if (data == null || data.isEmpty) {
                      return AppStrings.emailRequired;
                    } else if (!AppRegex.isEmailValid(data.trim())) {
                      return AppStrings.emailInvalid;
                    }
                    return null;
                  },
                ),
                verticalSpace(48),
                AppTextButton(
                  buttonText: AppStrings.continueButton,
                  textStyle: TextStyles.font16White,
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                    if (_formKey.currentState!.validate()) {
                      final email = _emailController.text.trim();
                       GoRouter.of(
                      context,
                    ).pushNamed(Routes.verificationEmailName);
                      debugPrint('Email entered: $email');
                    }
                   
                  },
                  borderRadius: 32,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
