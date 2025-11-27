import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/widgets/app_text_form.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/custom_app_bar.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/update_button.dart';
import 'package:flutter/widgets.dart';

class ResetPasswordScreenBody extends StatelessWidget {
  const ResetPasswordScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          verticalSpace(20),
          CustomAppBar(name: AppStrings.resetPasswordTitle),
          verticalSpace(32),
          AppTextFormField(
            // controller: controller,
            labelText: AppStrings.currentPasswordHint,
            hintText: AppStrings.currentPasswordHint,
          ),
          verticalSpace(24),
          AppTextFormField(
            // controller: controller,
            labelText: AppStrings.newPasswordHint,
            hintText: AppStrings.newPasswordHint,
          ),
          verticalSpace(24),

          AppTextFormField(
            // controller: controller,
            labelText: AppStrings.confirmPasswordHint,
            hintText: AppStrings.confirmPasswordHint,
          ),
          verticalSpace(54),
          UpdateButton(onPressed: ()
          {

          }, isEnabled: false)
          
        ],
      ),
    );
  }
}
