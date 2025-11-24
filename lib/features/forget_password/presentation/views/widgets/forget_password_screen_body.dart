import 'dart:developer';

import 'package:exams_app/core/form_validator/form_validators.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_events.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:exams_app/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/containue_button.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/custom_app_bar.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/email_field.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/password_sub_tittle_text.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/password_title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgetPasswordScreenBody extends StatelessWidget {
  final VoidCallback? onNext;
  const ForgetPasswordScreenBody({super.key, this.onNext});

  @override
  Widget build(BuildContext context) {
    log("ForgetPasswordScreenBody build called");
    final viewModel = context.read<ForgetPasswordViewModel>();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocConsumer<ForgetPasswordViewModel, ForgetPasswordStates>(
          listenWhen: (previous, current) =>
              previous.forgetPasswordState != current.forgetPasswordState &&
              previous.resendCodeState == current.resendCodeState,
          listener: (context, state) {
            // Safety check: If resend code is active, do not react to forget password state
            // This prevents accidental navigation if state.copyWith retained old success state
            // and listenWhen logic failed or was bypassed.
            if (state.resendCodeState?.isLoading == true ||
                state.resendCodeState?.data != null) {
              return;
            }

            final forgetPasswordState = state.forgetPasswordState;

            if (forgetPasswordState?.isLoading ?? false) {
              log("📤 Showing loading dialog...");
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => Center(child: CircularProgressIndicator()),
              );
            } else if (forgetPasswordState?.data != null) {
              log("✅ Success: ${forgetPasswordState?.data!.info}");

              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    forgetPasswordState!.data!.info ??
                        AppStrings.successCodeSent,
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 3),
                  behavior: SnackBarBehavior.floating,
                ),
              );

              onNext?.call();
            } else if (forgetPasswordState?.errorMessage != null) {
              log(" Error: ${forgetPasswordState?.errorMessage}");

              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    forgetPasswordState!.errorMessage!,
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.red,
                  duration: Duration(seconds: 4),
                  behavior: SnackBarBehavior.floating,
                  action: SnackBarAction(
                    label: AppStrings.retry,
                    textColor: Colors.white,
                    onPressed: () {
                      final form = viewModel.emailFormKey.currentState!;
                      if (form.validate()) {
                        viewModel.doIntent(ValidateEmailEvent());
                      }
                    },
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Form(
                key: viewModel.emailFormKey,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8, top: 16),
                      child: CustomAppBar(),
                    ),
                    verticalSpace(40),
                    const PasswordTitleText(),
                    verticalSpace(16),
                    const PasswordSubTittleText(),
                    verticalSpace(32),
                    EmailField(
                      validator: FormValidators.validateEmail,
                      textLabel: AppStrings.emailLabel,
                      textHint: AppStrings.emailHint,
                      controller: viewModel.emailController,
                    ),
                    verticalSpace(48),
                    ContinueButton(
                      onPressed: () {
                        final form = viewModel.emailFormKey.currentState!;
                        if (form.validate()) {
                          viewModel.doIntent(ValidateEmailEvent());
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
